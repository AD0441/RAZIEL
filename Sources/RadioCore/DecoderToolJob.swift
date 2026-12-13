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
    try Task.checkCancellation()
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
    let preparation = input.tool.audioStaging
    let staged = preparation?.inputFile(in: directory)
    // Register cleanup before the first await/read: preparation may fail halfway.
    defer { preparation?.removeTemporaryFiles(in: directory) }
    var prepared = input
    if let preparation, let staged {
      try await preparation.prepare(input: input, output: staged)
      prepared.file = staged
    }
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
    try Task.checkCancellation()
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
          try DecoderAudioStaging.wrapPCM(raw: raw, wav: wav, rate: 8000)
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
}
