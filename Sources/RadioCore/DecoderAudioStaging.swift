import Foundation

/// One preparation contract per decoder; its temporary files belong to the job.
enum DecoderAudioStaging {
  case wave(minimumSampleRate: Double)
  case freeDV
  case drmIF

  var minimumSampleRate: Double {
    switch self {
    case .wave(let minimum): minimum
    case .freeDV: 0
    case .drmIF: 48000
    }
  }
  var outputSampleRate: Double {
    if case .freeDV = self { 8000 } else { 48000 }
  }
  func inputFile(in directory: URL) -> URL {
    let name =
      switch self {
      case .wave: "input.wav"
      case .freeDV: "input.s16"
      case .drmIF: "input.pcm"
      }
    return directory.appendingPathComponent(name)
  }
  private func rawFile(in directory: URL) -> URL {
    if case .wave = self {
      directory.appendingPathComponent("input.s16")
    } else {
      inputFile(in: directory)
    }
  }
  func removeTemporaryFiles(in directory: URL) {
    for file in Set([inputFile(in: directory), rawFile(in: directory)]) {
      try? FileManager.default.removeItem(at: file)
    }
  }
  func prepare(input: DecoderToolInput, output: URL) async throws {
    let reader = try AudioFileReader(url: input.file, channel: input.audioChannel)
    guard reader.duration <= 1800, reader.sampleRate >= minimumSampleRate else {
      throw DecoderToolError.invalidInput
    }
    let rate = outputSampleRate
    let resampler = try StreamingAudioResampler(sampleRate: reader.sampleRate, outputRate: rate)
    let raw = rawFile(in: output.deletingLastPathComponent())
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
    if case .wave = self {
      try Self.wrapPCM(raw: raw, wav: output, rate: Int(rate))
      try FileManager.default.removeItem(at: raw)
    }
  }
  static func wrapPCM(raw: URL, wav: URL, rate: Int) throws {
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
      try Task.checkCancellation()
      try target.write(contentsOf: data)
    }
  }
}

extension DecoderTool {
  var audioStaging: DecoderAudioStaging? {
    switch self {
    case .ais, .sensors, .vdl2, .hfdl, .adsb: nil
    case .freedv1600, .freedv700C, .freedv700D, .freedv700E: .freeDV
    case .drm: .drmIF
    case .packet300: .wave(minimumSampleRate: 0)
    case .packet9600: .wave(minimumSampleRate: 44100)
    case .rs41, .m10, .m20, .dfm: .wave(minimumSampleRate: 48000)
    }
  }
}
