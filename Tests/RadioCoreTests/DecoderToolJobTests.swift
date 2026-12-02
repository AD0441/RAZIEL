import Foundation
import Testing

@testable import RadioCore

@Suite(.serialized) struct DecoderToolJobTests {
  private func environment() throws -> (tools: URL, fixtures: URL) {
    let base = try #require(ProcessInfo.processInfo.environment["RADIO_FILE_ENGINE_TEST_ROOT"])
    return (
      URL(fileURLWithPath: base).appendingPathComponent("file-engines/bin"),
      URL(fileURLWithPath: base).appendingPathComponent("decoder-fixtures")
    )
  }
  private func directory() -> URL {
    FileManager.default.temporaryDirectory.appendingPathComponent(
      "raziel-tool-test-" + UUID().uuidString)
  }
  @Test(arguments: [DecoderTool.ais, .sensors, .adsb])
  func realIQEnginesProduceKnownSyntheticResults(_ tool: DecoderTool) async throws {
    let env = try environment()
    let dir = directory()
    defer { try? FileManager.default.removeItem(at: dir) }
    let filename =
      tool == .ais
      ? "ais_288000_synthetic.cf32"
      : tool == .sensors ? "weather_250000_synthetic.cf32" : "adsb_2400000_synthetic.cf32"
    let rate = tool == .ais ? 288000.0 : tool == .sensors ? 250000 : 2_400_000
    let center = tool == .ais ? 162000000.0 : tool == .sensors ? 433_920_000 : 1_090_000_000
    let input = DecoderToolInput(
      tool: tool, file: env.fixtures.appendingPathComponent(filename), format: .cf32,
      sampleRate: rate, centerHz: center, channelHz: center)
    let result = try await DecoderToolJob.run(
      input: input, executable: env.tools.appendingPathComponent(tool.executableName),
      directory: dir)
    #expect(result.exitCode == 0 && !result.progress.events.isEmpty)
    if tool == .ais {
      let position = try #require(result.progress.events.first { $0.location != nil })
      #expect(position.entityID == "123456789")
      #expect(
        abs((position.latitude ?? 0) + 33.45) < 0.001
          && abs((position.longitude ?? 0) + 70.66) < 0.001)
    } else if tool == .sensors {
      #expect(
        result.progress.events.contains {
          $0.entityID.contains("42") && $0.message.contains("21.500")
        })
      #expect(result.progress.events.allSatisfy { $0.location == nil })
    } else {
      #expect(result.progress.events.contains { $0.entityID == "40621D" && $0.location != nil })
    }
  }
  @Test(arguments: [DecoderTool.packet300, .packet9600])
  func packetFileJobsRetainFCSAndAPRSPosition(_ tool: DecoderTool) async throws {
    let env = try environment()
    let dir = directory()
    defer { try? FileManager.default.removeItem(at: dir) }
    let name = tool == .packet300 ? "packet300.wav" : "packet9600.wav"
    let result = try await DecoderToolJob.run(
      input: DecoderToolInput(tool: tool, file: env.fixtures.appendingPathComponent(name)),
      executable: env.tools.appendingPathComponent("atest"), directory: dir)
    #expect(result.exitCode == 0)
    let position = try #require(
      result.progress.events.first { $0.entityID == "N0CALL" && $0.location != nil })
    #expect(
      abs((position.latitude ?? 0) + 33.45) < 0.001
        && abs((position.longitude ?? 0) + 70.65) < 0.001)
    #expect(!FileManager.default.fileExists(atPath: dir.appendingPathComponent("input.wav").path))
    #expect(
      !String(
        decoding: try Data(contentsOf: dir.appendingPathComponent("input.json")), as: UTF8.self
      ).contains("centerHz"))
  }
  @Test(arguments: [DecoderTool.freedv1600, .freedv700C, .freedv700D, .freedv700E])
  func classicFreeDVFileJobsProduceBoundedVoiceWAV(_ tool: DecoderTool) async throws {
    let env = try environment()
    let dir = directory()
    defer { try? FileManager.default.removeItem(at: dir) }
    let mode = String(tool.rawValue.dropFirst(6))
    let result = try await DecoderToolJob.run(
      input: DecoderToolInput(
        tool: tool, file: env.fixtures.appendingPathComponent("freedv-" + mode + ".wav")),
      executable: env.tools.appendingPathComponent("freedv_rx"), directory: dir)
    #expect(result.exitCode == 0)
    let url = try #require(result.voiceURL)
    let reader = try AudioFileReader(url: url)
    #expect(reader.sampleRate == 8000 && reader.duration > 1 && reader.duration <= 12)
    var peak: Float = 0
    while let samples = try reader.next() { peak = max(peak, samples.map { abs($0) }.max() ?? 0) }
    #expect(peak > 0.001)
  }
  @Test(
    .enabled(if: ProcessInfo.processInfo.environment["RADIO_INDEPENDENT_CORPUS"] != nil),
    arguments: [DecoderTool.rs41, .vdl2, .hfdl, .drm])
  func independentRecordingsUseTheAppFileJob(_ tool: DecoderTool) async throws {
    let env = try environment()
    let root = URL(
      fileURLWithPath: try #require(ProcessInfo.processInfo.environment["RADIO_INDEPENDENT_CORPUS"])
    )
    let dir = directory()
    defer { try? FileManager.default.removeItem(at: dir) }
    var input: DecoderToolInput
    switch tool {
    case .rs41:
      input = DecoderToolInput(
        tool: tool, file: root.appendingPathComponent("research/RS/rs41/wav/rs41pre_20150802.wav"),
        inverted: true)
    case .vdl2:
      input = DecoderToolInput(
        tool: tool, file: root.appendingPathComponent("research/vdl2_opflasher_105k.cs16"),
        format: .cs16, sampleRate: 105000, centerHz: 136_800_000, channelHz: 136_800_000)
    case .hfdl:
      input = DecoderToolInput(
        tool: tool, file: root.appendingPathComponent("research/hfdl_48k.cs16"), format: .cs16,
        sampleRate: 48000, centerHz: 21_931_000, channelHz: 21_931_000)
    default:
      input = DecoderToolInput(
        tool: .drm, file: root.appendingPathComponent("drm-independent.wav"), inverted: true)
    }
    let result = try await DecoderToolJob.run(
      input: input, executable: env.tools.appendingPathComponent(tool.executableName),
      directory: dir)
    #expect(result.exitCode == 0)
    if tool == .drm {
      let reader = try AudioFileReader(url: #require(result.voiceURL))
      #expect(reader.duration > 55 && reader.sampleRate == 48000)
      #expect(
        result.progress.log.contains("FAC=1 SDC=1")
          && result.progress.log.contains("Voice Of Nigeria"))
    } else {
      let minimum = tool == .rs41 ? 60 : tool == .hfdl ? 42 : 10
      #expect(result.progress.events.count >= minimum)
      if tool == .rs41 { #expect(result.progress.events.allSatisfy { $0.observedAt == nil }) }
    }
  }
  @Test func drmSilenceAndPartialEOFDoNotLoopOrInventVoice() async throws {
    let env = try environment()
    let dir = directory()
    defer { try? FileManager.default.removeItem(at: dir) }
    let result = try await DecoderToolJob.run(
      input: DecoderToolInput(
        tool: .drm, file: env.fixtures.appendingPathComponent("drm-silence.wav")),
      executable: env.tools.appendingPathComponent("dream-raziel"), directory: dir)
    #expect(result.exitCode == 0 && result.voiceURL == nil && result.progress.events.isEmpty)
    #expect(result.progress.log.contains("FAC=0 SDC=0"))
  }
  @Test func cancellationStopsTheOwnedFileProcess() async throws {
    let env = try environment()
    let root = directory()
    let job = directory()
    try FileManager.default.createDirectory(at: root, withIntermediateDirectories: true)
    defer {
      try? FileManager.default.removeItem(at: root)
      try? FileManager.default.removeItem(at: job)
    }
    let executable = root.appendingPathComponent("test-cancellation.sh")
    try "#!/bin/sh\nexec /bin/sleep 10\n".write(to: executable, atomically: true, encoding: .utf8)
    try FileManager.default.setAttributes([.posixPermissions: 0o755], ofItemAtPath: executable.path)
    let input = DecoderToolInput(
      tool: .ais, file: env.fixtures.appendingPathComponent("ais_288000_synthetic.cf32"),
      format: .cf32, sampleRate: 288000, centerHz: 162_000_000, channelHz: 162_000_000)
    let task = Task {
      try await DecoderToolJob.run(input: input, executable: executable, directory: job)
    }
    try await Task.sleep(for: .milliseconds(300))
    let started = ProcessInfo.processInfo.systemUptime
    task.cancel()
    do {
      _ = try await task.value
      Issue.record("Cancellation returned success")
    } catch is CancellationError { #expect(ProcessInfo.processInfo.systemUptime - started < 3) }
  }
}
