import Darwin
import Foundation

public struct DecoderToolProgress: Sendable {
  public let log: String
  public let events: [ReceptionEvent]
  public let discardedLines: Int
}
public struct DecoderToolResult: Sendable {
  public let directory: URL
  public let exitCode: Int32
  public let progress: DecoderToolProgress
  public let voiceURL: URL?
}
private final class ToolProcess: @unchecked Sendable {
  let process = Process(), output = Pipe(), errors = Pipe(), lock = NSLock()
  private var text = "", pending = Data(), events: [ReceptionEvent] = [], index = 0, discarded = 0,
    streamsEnded = 0
  private var cancelled = false
  let input: DecoderToolInput, jobID: String
  init(input: DecoderToolInput, jobID: String) {
    self.input = input
    self.jobID = jobID
  }
  func consume(_ data: Data, stdout: Bool) {
    lock.lock()
    defer { lock.unlock() }
    if data.isEmpty {
      streamsEnded += 1
      if stdout && !pending.isEmpty {
        accept(pending)
        pending.removeAll()
      }
      return
    }
    let chunk = String(decoding: data, as: UTF8.self).replacingOccurrences(
      of: #"\x1B\[[0-?]*[ -/]*[@-~]"#, with: "", options: .regularExpression)
    text = String((text + chunk).suffix(65536))
    guard stdout else { return }
    pending.append(data)
    while let newline = pending.firstIndex(of: 10) {
      let line = Data(pending.prefix(upTo: newline))
      pending.removeSubrange(...newline)
      accept(line)
    }
    if pending.count > 262144 {
      pending.removeAll(keepingCapacity: true)
      discarded += 1
    }
  }
  private func accept(_ line: Data) {
    index += 1
    if let event = DecoderToolEvents.event(
      line: line, tool: input.tool, jobID: jobID, index: index,
      source: input.tool.title + " · " + String(jobID.prefix(8)) + " · "
        + input.file.lastPathComponent)
    {
      events.append(event)
      if events.count > 500 { events.removeFirst(events.count - 500) }
    } else if line.first == 123 {
      discarded += 1
    }
  }
  var finishedReading: Bool { lock.withLock { streamsEnded == 2 } }
  var snapshot: DecoderToolProgress {
    lock.withLock { .init(log: text, events: events, discardedLines: discarded) }
  }
  func cancel() {
    let stop = lock.withLock {
      let first = !cancelled
      cancelled = true
      return first
    }
    guard stop, process.isRunning else { return }
    process.terminate()
    DispatchQueue.global(qos: .utility).asyncAfter(deadline: .now() + 2) { [self] in
      if process.isRunning { kill(process.processIdentifier, SIGKILL) }
    }
  }
  deinit {
    output.fileHandleForReading.readabilityHandler = nil
    errors.fileHandleForReading.readabilityHandler = nil
  }
}

public enum DecoderToolJob {
  public static func run(
    input: DecoderToolInput, executable: URL, directory: URL,
    progress: @escaping @Sendable (DecoderToolProgress) async -> Void = { _ in }
  ) async throws -> DecoderToolResult {
    try input.validate()
    guard executable.isFileURL, FileManager.default.isExecutableFile(atPath: executable.path),
      FileManager.default.isExecutableFile(atPath: "/usr/bin/sandbox-exec")
    else { throw DecoderToolError.unavailable }
    guard !FileManager.default.fileExists(atPath: directory.path) else {
      throw DecoderToolError.failed("La carpeta del trabajo ya existe.")
    }
    try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
    let encoder = JSONEncoder()
    encoder.outputFormatting = [.prettyPrinted, .sortedKeys, .withoutEscapingSlashes]
    if input.tool.usesIQ {
      try encoder.encode(input).write(
        to: directory.appendingPathComponent("input.json"), options: .atomic)
    } else {
      let manifest: [String: String] = [
        "tool": input.tool.rawValue, "file": input.file.path,
        "audioChannel": String(describing: input.audioChannel), "inverted": String(input.inverted),
      ]
      try encoder.encode(manifest).write(
        to: directory.appendingPathComponent("input.json"), options: .atomic)
    }
    let staged: URL?
    if input.tool.isFreeDV || input.tool == .drm
      || [.packet300, .packet9600, .rs41, .m10, .m20, .dfm].contains(input.tool)
    {
      staged = directory.appendingPathComponent(
        input.tool == .drm ? "input.pcm" : input.tool.isFreeDV ? "input.s16" : "input.wav")
      try await prepareAudio(input: input, output: staged!)
    } else {
      staged = nil
    }
    defer { if let staged { try? FileManager.default.removeItem(at: staged) } }
    var prepared = input
    if [.rs41, .m10, .m20, .dfm].contains(input.tool), let staged { prepared.file = staged }
    let runner = ToolProcess(input: input, jobID: UUID().uuidString)
    let process = runner.process
    guard let rawPath = realpath(directory.path, nil) else { throw DecoderToolError.invalidInput }
    let physicalPath = String(cString: rawPath)
    free(rawPath)
    let literal = String(decoding: try encoder.encode(physicalPath), as: UTF8.self)
    let profile =
      "(version 1)(allow default)(deny network*)(deny file-write*)(allow file-write* (subpath \(literal)))"
    process.executableURL = URL(fileURLWithPath: "/usr/bin/sandbox-exec")
    process.arguments =
      ["-p", profile, executable.path] + prepared.arguments(directory: directory, stagedPCM: staged)
    process.currentDirectoryURL = directory
    process.standardInput = FileHandle.nullDevice
    var environment = ProcessInfo.processInfo.environment
    environment["XDG_CONFIG_HOME"] = directory.path
    process.environment = environment
    process.standardOutput = runner.output
    process.standardError = runner.errors
    runner.output.fileHandleForReading.readabilityHandler = { handle in
      let data = handle.availableData
      runner.consume(data, stdout: true)
      if data.isEmpty { handle.readabilityHandler = nil }
    }
    runner.errors.fileHandleForReading.readabilityHandler = { handle in
      let data = handle.availableData
      runner.consume(data, stdout: false)
      if data.isEmpty { handle.readabilityHandler = nil }
    }
    defer {
      runner.cancel()
      runner.output.fileHandleForReading.readabilityHandler = nil
      runner.errors.fileHandleForReading.readabilityHandler = nil
    }
    try process.run()
    return try await withTaskCancellationHandler {
      let deadline = ProcessInfo.processInfo.systemUptime + 1800
      while process.isRunning {
        try Task.checkCancellation()
        guard ProcessInfo.processInfo.systemUptime < deadline else {
          throw DecoderToolError.timeout
        }
        await progress(runner.snapshot)
        try await Task.sleep(for: .milliseconds(200))
      }
      // isRunning is already false. waitUntilExit can wait on a different run loop
      // after an async executor hop, even though the owned child has exited.
      try Task.checkCancellation()
      for _ in 0..<20 {
        if runner.finishedReading { break }
        try await Task.sleep(for: .milliseconds(25))
      }
      let state = runner.snapshot
      try state.log.write(
        to: directory.appendingPathComponent("decoder.log"), atomically: true, encoding: .utf8)
      try ReceptionEventDocument(events: state.events).encoded().write(
        to: directory.appendingPathComponent("events.json"), options: .atomic)
      var voice: URL?
      if process.terminationStatus == 0 && input.tool.isFreeDV {
        let raw = directory.appendingPathComponent("voice.s16")
        let wav = directory.appendingPathComponent("voice.wav")
        if (try? raw.resourceValues(forKeys: [.fileSizeKey]).fileSize) ?? 0 > 0 {
          try wrapPCM(raw: raw, wav: wav, rate: 8000)
          try? FileManager.default.removeItem(at: raw)
          voice = wav
        }
      } else if process.terminationStatus == 0 && input.tool == .drm {
        let wav = directory.appendingPathComponent("decoded.wav")
        if (try? wav.resourceValues(forKeys: [.fileSizeKey]).fileSize) ?? 0 > 44 { voice = wav }
      }
      await progress(state)
      return .init(
        directory: directory, exitCode: process.terminationStatus, progress: state, voiceURL: voice)
    } onCancel: {
      runner.cancel()
    }
  }
  private static func prepareAudio(input: DecoderToolInput, output: URL) async throws {
    let reader = try AudioFileReader(url: input.file, channel: input.audioChannel)
    guard reader.duration <= 1800, input.tool != .drm || reader.sampleRate >= 48000 else { throw DecoderToolError.invalidInput }
    let discriminator = [DecoderTool.rs41, .m10, .m20, .dfm, .packet9600].contains(input.tool)
    guard !discriminator || reader.sampleRate >= (input.tool == .packet9600 ? 44100 : 48000) else {
      throw DecoderToolError.invalidInput
    }
    let rate = input.tool.isFreeDV ? 8000.0 : 48000.0
    let resampler = try StreamingAudioResampler(sampleRate: reader.sampleRate, outputRate: rate)
    let raw =
      input.tool.isFreeDV || input.tool == .drm
      ? output : output.deletingPathExtension().appendingPathExtension("s16")
    FileManager.default.createFile(atPath: raw.path, contents: nil)
    let handle = try FileHandle(forWritingTo: raw)
    defer { try? handle.close() }
    func write(_ samples: [Float]) throws {
      let pcm = samples.map { Int16(max(-1, min(1, $0.isFinite ? $0 : 0)) * 32767).littleEndian }
      try pcm.withUnsafeBytes { try handle.write(contentsOf: Data($0)) }
    }
    while let samples = try reader.next() {
      try Task.checkCancellation()
      try write(resampler.process(samples))
    }
    try write(resampler.finish())
    try handle.close()
    if !input.tool.isFreeDV && input.tool != .drm {
      try wrapPCM(raw: raw, wav: output, rate: Int(rate))
      try FileManager.default.removeItem(at: raw)
    }
  }
  private static func wrapPCM(raw: URL, wav: URL, rate: Int) throws {
    let size = try raw.resourceValues(forKeys: [.fileSizeKey]).fileSize ?? 0
    guard size > 0, size < 1_000_000_000, size % 2 == 0 else { throw DecoderToolError.invalidInput }
    var header = Data("RIFF".utf8)
    func u32(_ n: UInt32) {
      var v = n.littleEndian
      withUnsafeBytes(of: &v) { header.append(contentsOf: $0) }
    }
    func u16(_ n: UInt16) {
      var v = n.littleEndian
      withUnsafeBytes(of: &v) { header.append(contentsOf: $0) }
    }
    u32(UInt32(size + 36))
    header.append(Data("WAVEfmt ".utf8))
    u32(16)
    u16(1)
    u16(1)
    u32(UInt32(rate))
    u32(UInt32(rate * 2))
    u16(2)
    u16(16)
    header.append(Data("data".utf8))
    u32(UInt32(size))
    FileManager.default.createFile(atPath: wav.path, contents: header)
    let source = try FileHandle(forReadingFrom: raw)
    let target = try FileHandle(forWritingTo: wav)
    defer {
      try? source.close()
      try? target.close()
    }
    try target.seekToEnd()
    while let data = try source.read(upToCount: 65536), !data.isEmpty {
      try target.write(contentsOf: data)
    }
  }
}
