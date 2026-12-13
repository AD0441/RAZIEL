import AVFoundation
import Foundation
import Testing

@testable import RadioCore
@testable import RadioWorkbench

private func qualityDirectory() throws -> URL {
  let url = FileManager.default.temporaryDirectory.appendingPathComponent(
    "raziel-quality-regression-" + UUID().uuidString)
  try FileManager.default.createDirectory(at: url, withIntermediateDirectories: true)
  return url
}
private func pythonLiteral(_ text: String) throws -> String {
  let encoder = JSONEncoder()
  encoder.outputFormatting = .withoutEscapingSlashes
  return String(decoding: try encoder.encode(text), as: UTF8.self)
}
private func waitForQualityMarker(_ marker: URL) async throws {
  for _ in 0..<300 {
    if FileManager.default.fileExists(atPath: marker.path) { return }
    try await Task.sleep(for: .milliseconds(10))
  }
  Issue.record("The isolated helper did not reach its marker")
  throw RadioError.invalidAudio
}
private actor QualityUpdates {
  var terminal = false
  var acarsCount = 0
  func receive(_ update: RadioUpdate) {
    terminal = terminal || update.finished
    acarsCount = max(acarsCount, update.acarsMessages.count)
  }
}
private struct FTXRun: Sendable {
  let mode: RadioMode
  let live: Bool
}
private enum FTXStall: CaseIterable { case afterEOF, neverRead }

@Suite(.serialized) private struct QualityFTXCancellation {
  @Test(
    arguments: [
      FTXRun(mode: .ft8, live: false), FTXRun(mode: .ft4, live: false),
      FTXRun(mode: .ft8, live: true), FTXRun(mode: .ft4, live: true),
    ], FTXStall.allCases)
  func qualityFTXCancellationStopsTheActiveHelper(_ run: FTXRun, stall: FTXStall)
    async throws
  {
    let mode = run.mode
    let root = try qualityDirectory()
    defer { try? FileManager.default.removeItem(at: root) }
    let marker = root.appendingPathComponent("started")
    let helper = root.appendingPathComponent("ftx-helper.py")
    let source = """
      #!/usr/bin/python3
      import signal,sys,time,pathlib
      signal.signal(signal.SIGTERM,signal.SIG_IGN)
      \(stall == .afterEOF ? "sys.stdin.buffer.read()" : "pass")
      pathlib.Path(\(try pythonLiteral(marker.path))).write_text('ready')
      time.sleep(8)
      """
    try source.write(to: helper, atomically: true, encoding: .utf8)
    try FileManager.default.setAttributes([.posixPermissions: 0o700], ofItemAtPath: helper.path)
    let fixture = try #require(
      Bundle.module.url(
        forResource: mode.rawValue + "_12000_cq_clean", withExtension: "wav",
        subdirectory: "Fixtures"
      ))
    let worker = RadioWorker(ftxExecutableURL: helper)
    let updates = QualityUpdates()
    let ring = try AudioSampleRing(capacity: 524288)
    if run.live { ring.writeMono([Float](repeating: 0, count: 420000)) }
    let task = Task {
      if run.live {
        try await worker.decodeLive(ring: ring, sampleRate: 12000, mode: mode, settings: .init()) {
          await updates.receive($0)
        }
      } else {
        try await worker.decodeFile(url: fixture, mode: mode, settings: .init()) {
          await updates.receive($0)
        }
      }
    }
    defer {
      task.cancel()
      ring.finish()
    }
    try await waitForQualityMarker(marker)
    try await Task.sleep(for: .milliseconds(100))
    let started = ProcessInfo.processInfo.systemUptime
    task.cancel()
    let cancelCall = ProcessInfo.processInfo.systemUptime - started
    print("QUALITY_CANCEL_CALL_SECONDS=\(cancelCall)")
    #expect(cancelCall < 0.35, "Task.cancel blocked its caller for \(cancelCall) seconds")
    await #expect(throws: CancellationError.self) { try await task.value }
    let elapsed = ProcessInfo.processInfo.systemUptime - started
    #expect(elapsed < 4.5, "Cancellation took \(elapsed) seconds")
    #expect(await !updates.terminal)
  }

}

@Test func qualityFTXTimingDoesNotInvalidateOtherModes() throws {
  for invalid in [-1.0, Double.nan, Double.infinity] {
    var settings = DecoderSettings()
    settings.ftxStartSeconds = invalid
    try settings.validated(sampleRate: 48000, mode: .morse)
    try settings.validated(sampleRate: 48000, mode: .packet)
    #expect(throws: RadioError.self) { try settings.validated(sampleRate: 48000, mode: .ft8) }
    #expect(throws: RadioError.self) { try settings.validated(sampleRate: 48000, mode: .ft4) }
  }
}

@Test @MainActor func qualityKiwiStartClearsPreviousCaptureState() async throws {
  let root = try qualityDirectory()
  defer { try? FileManager.default.removeItem(at: root) }
  let suite = "raziel-quality-" + UUID().uuidString
  let defaults = try #require(UserDefaults(suiteName: suite))
  defer { defaults.removePersistentDomain(forName: suite) }
  let preferences = AppPreferencesStore(defaults: defaults)
  preferences.values.restoreSession = false
  preferences.values.libraryPath = root.path
  let receiver = ReceiverStore(
    preferences: preferences, inputProfileURL: root.appendingPathComponent("profiles.json"))
  receiver.progress = 0.9
  receiver.captureSampleRate = 96000
  receiver.sourceChannelCount = 2
  receiver.sstvCalibration = SSTVCalibration(
    clockPPM: 12, centerHz: 1900, syncLines: 20, jitterMilliseconds: 0.2)
  receiver.selectedACARSMessage = UUID()
  receiver.inputSource = .kiwi
  receiver.kiwiConfiguration.endpoint = "invalid"
  receiver.startLive()
  defer { receiver.stop() }
  #expect(
    receiver.progress == 0 && receiver.captureSampleRate == 0 && receiver.sourceChannelCount == 0)
  #expect(receiver.sstvCalibration == nil && receiver.selectedACARSMessage == nil)
}

@Test func qualityACARSPublishesWhileAudioSenderIsPaused() async throws {
  let root = try qualityDirectory()
  defer { try? FileManager.default.removeItem(at: root) }
  let helper = root.appendingPathComponent("acars-helper.py")
  let release = root.appendingPathComponent("release")
  let updates = QualityUpdates()
  let source = """
    #!/usr/bin/python3
    import sys,time,pathlib,json
    sys.stdin.buffer.read(4096)
    marker=pathlib.Path(\(try pythonLiteral(release.path)))
    deadline=time.monotonic()+5
    while not marker.exists() and time.monotonic()<deadline:time.sleep(.01)
    print(json.dumps({'timestamp':1700000000,'mode':'2','registration':'.TEST01','ack':'!','label':'H1','block':'A','payload':'SYNTHETIC','endBlock':3,'parityCorrections':0,'levelDB':-20}),flush=True)
    sys.stdin.buffer.read()
    """
  try source.write(to: helper, atomically: true, encoding: .utf8)
  try FileManager.default.setAttributes([.posixPermissions: 0o700], ofItemAtPath: helper.path)
  let worker = RadioWorker(acarsExecutableURL: helper)
  let ring = try AudioSampleRing()
  ring.writeMono([Float](repeating: 0, count: 8192))
  let task = Task {
    try await worker.decodeLive(ring: ring, sampleRate: 48000, mode: .acars, settings: .init()) {
      update in
      await updates.receive(update)
      if !FileManager.default.fileExists(atPath: release.path) { try? Data().write(to: release) }
    }
  }
  defer {
    task.cancel()
    ring.finish()
  }
  for _ in 0..<200 {
    if await updates.acarsCount == 1 { break }
    try await Task.sleep(for: .milliseconds(10))
  }
  #expect(await updates.acarsCount == 1 && !ring.isFinished)
  task.cancel()
  await #expect(throws: CancellationError.self) { try await task.value }
}

@Test @MainActor func qualityEventImportBenchmark() {
  let now = Date()
  let events = (0..<5000).map { index in
    ReceptionEvent(
      id: "quality-\(index)", source: "Synthetic", sourceKind: .imported, protocolName: "TEST",
      entityID: "LAB", receivedAt: now.addingTimeInterval(-Double(index)),
      message: "Synthetic event", integrity: "unverified")
  }
  var times: [Double] = []
  for _ in 0..<3 {
    let store = ReceptionEventStore()
    let start = ProcessInfo.processInfo.systemUptime
    store.ingest(events)
    times.append((ProcessInfo.processInfo.systemUptime - start) * 1000)
    #expect(store.events.count == 5000)
  }
  print("QUALITY_EVENT_IMPORT_MS=\(times)")
}

@Test @MainActor func qualityEventBatchValidatesDeduplicatesAndKeepsNewestRecords() throws {
  let now = Date()
  func event(_ id: String, seconds: Double = 0, latitude: Double? = nil) -> ReceptionEvent {
    ReceptionEvent(
      id: id, source: "Synthetic", sourceKind: .imported, protocolName: "TEST", entityID: "LAB",
      receivedAt: now.addingTimeInterval(seconds), latitude: latitude,
      longitude: latitude == nil ? nil : 0, message: "Original payload", integrity: "unverified")
  }
  let store = ReceptionEventStore()
  store.ingest([
    event("shared", latitude: 99), event("shared"), event("shared"), event("newer", seconds: 1),
  ])
  #expect(store.events.map(\.id) == ["newer", "shared"])
  #expect(
    store.events.allSatisfy { $0.message == "Original payload" && $0.sourceKind == .imported })
  let importBatch = (0..<6000).map { event("bounded-\($0)", seconds: -Double($0)) }
  store.ingest(importBatch)
  #expect(store.events.count == 5000 && Set(store.events.map(\.id)).count == 5000)
  #expect(store.events.first?.id == "newer" && !store.events.contains { $0.id == "bounded-5999" })
  let before = store.events.map(\.id)
  store.ingest(store.events)
  store.ingest([])
  #expect(store.events.map(\.id) == before)
  let document = try ReceptionEventDocument.decode(
    ReceptionEventDocument(events: store.events).encoded())
  #expect(document.events.count == 5000)
}

@Test(arguments: [DecoderTool.packet300, .freedv1600, .drm])
func qualityFailedAudioPreparationRemovesOnlyItsStaging(_ tool: DecoderTool) async throws {
  let root = try qualityDirectory()
  defer { try? FileManager.default.removeItem(at: root) }
  let inputURL = root.appendingPathComponent("invalid-sample.wav")
  let format = try #require(
    AVAudioFormat(
      commonFormat: .pcmFormatFloat32, sampleRate: 48000, channels: 1, interleaved: false))
  let buffer = try #require(AVAudioPCMBuffer(pcmFormat: format, frameCapacity: 16384))
  buffer.frameLength = 16384
  let plane = try #require(buffer.floatChannelData)[0]
  for index in 0..<16384 { plane[index] = index == 8193 ? .nan : 0.1 }
  do {
    let writer = try AVAudioFile(forWriting: inputURL, settings: format.settings)
    try writer.write(from: buffer)
  }
  let original = try Data(contentsOf: inputURL)
  let job = root.appendingPathComponent("job")
  await #expect(throws: RadioError.self) {
    try await DecoderToolJob.run(
      input: DecoderToolInput(tool: tool, file: inputURL),
      executable: URL(fileURLWithPath: "/usr/bin/true"), directory: job)
  }
  for filename in ["input.wav", "input.s16", "input.pcm"] {
    #expect(!FileManager.default.fileExists(atPath: job.appendingPathComponent(filename).path))
  }
  #expect(FileManager.default.fileExists(atPath: job.appendingPathComponent("input.json").path))
  #expect(try Data(contentsOf: inputURL) == original)
}

@Test func qualityCancelledFileJobDoesNotStartOrCreateArtifacts() async throws {
  let root = try qualityDirectory()
  defer { try? FileManager.default.removeItem(at: root) }
  let input = root.appendingPathComponent("synthetic.cu8")
  try Data(repeating: 128, count: 8).write(to: input)
  let job = root.appendingPathComponent("job")
  let task = Task {
    while !Task.isCancelled { await Task.yield() }
    return try await DecoderToolJob.run(
      input: DecoderToolInput(tool: .sensors, file: input),
      executable: URL(fileURLWithPath: "/usr/bin/true"), directory: job)
  }
  task.cancel()
  await #expect(throws: CancellationError.self) { try await task.value }
  #expect(!FileManager.default.fileExists(atPath: job.path))
}

private actor QualityPermissionGate {
  private var continuation: CheckedContinuation<Bool, Never>?
  private var resolved = false
  var waiting: Bool { continuation != nil }
  func request() async -> Bool {
    if resolved { return false }
    return await withCheckedContinuation { continuation = $0 }
  }
  func resolve() {
    resolved = true
    continuation?.resume(returning: false)
    continuation = nil
  }
}

@Test @MainActor func qualityStoppedMicrophoneStartCannotResumeAfterPermission() async throws {
  let permission = QualityPermissionGate()
  let input = LiveAudioInput(requestPermission: { await permission.request() })
  let start = Task { try await input.start() }
  for _ in 0..<100 {
    if await permission.waiting { break }
    try await Task.sleep(for: .milliseconds(10))
  }
  #expect(await permission.waiting)
  input.stop()
  await permission.resolve()
  await #expect(throws: CancellationError.self) { try await start.value }
}

@Test @MainActor func qualityCancelledMicrophoneStartDoesNotRequestPermission() async throws {
  var requests = 0
  let input = LiveAudioInput(requestPermission: {
    requests += 1
    return false
  })
  let start = Task {
    while !Task.isCancelled { await Task.yield() }
    return try await input.start()
  }
  start.cancel()
  await #expect(throws: CancellationError.self) { try await start.value }
  #expect(requests == 0)
}

@Test func qualityUnrelatedSlotTimingDoesNotReachStreamingAudioHelpers() async throws {
  let fixture = try #require(
    Bundle.module.url(
      forResource: "olivia_8_500_8000_synthetic", withExtension: "wav", subdirectory: "Fixtures"))
  var settings = DecoderSettings()
  settings.frequency = 1500
  settings.ftxStartSeconds = .nan
  let worker = RadioWorker()
  let updates = QualityUpdates()
  try await worker.decodeFile(url: fixture, mode: .olivia, settings: settings) {
    await updates.receive($0)
  }
  #expect(await updates.terminal)
}
