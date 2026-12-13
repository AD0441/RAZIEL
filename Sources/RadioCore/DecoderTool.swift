import Foundation

/// File-only adapters. No device arguments, feeds, transmit commands or shell.
public enum DecoderTool: String, CaseIterable, Codable, Sendable, Identifiable {
  case ais, sensors, rs41, m10, m20, dfm, packet300, packet9600, freedv1600, freedv700C, freedv700D,
    freedv700E, vdl2, hfdl, adsb, drm
  public var id: String { rawValue }
  public var title: String {
    switch self {
    case .ais: "AIS · AIS-catcher"
    case .sensors: "Sensores · rtl_433"
    case .rs41: "Radiosonda RS41"
    case .m10: "Radiosonda M10"
    case .m20: "Radiosonda M20"
    case .dfm: "Radiosonda DFM"
    case .packet300: "Packet 300 · Dire Wolf"
    case .packet9600: "Packet 9600 · Dire Wolf"
    case .freedv1600: "FreeDV 1600"
    case .freedv700C: "FreeDV 700C"
    case .freedv700D: "FreeDV 700D"
    case .freedv700E: "FreeDV 700E"
    case .vdl2: "VDL2 · xng"
    case .hfdl: "HFDL · xng"
    case .adsb: "ADS-B · xng"
    case .drm: "DRM HF · Dream"
    }
  }
  public var executableName: String {
    switch self {
    case .ais: "AIS-catcher"
    case .sensors: "rtl_433"
    case .rs41: "rs41mod"
    case .m10: "m10mod"
    case .m20: "m10m20mod"
    case .dfm: "dfm09mod"
    case .packet300, .packet9600: "atest"
    case .freedv1600, .freedv700C, .freedv700D, .freedv700E: "freedv_rx"
    case .vdl2, .hfdl, .adsb: "xng"
    case .drm: "dream-raziel"
    }
  }
  public var usesIQ: Bool { audioStaging == nil }
  public var isFreeDV: Bool {
    switch self {
    case .freedv1600, .freedv700C, .freedv700D, .freedv700E: true
    default: false
    }
  }
  public var contract: String {
    switch self {
    case .ais:
      "I/Q complejo, ≥96 kS/s, centro 162,000 MHz para AIS A/B (161,975/162,025 MHz). Filtro RF ≥100 kHz. No audio NFM de voz."
    case .sensors:
      "I/Q complejo, normalmente 250 kS/s alrededor de 433,92 o 868 MHz. La tasa depende del dispositivo; no audio de altavoz."
    case .rs41, .dfm:
      "WAV del discriminador FM, mono ≥48 kHz. RF inicial 15–25 kHz; sin de-emphasis, squelch ni filtros de voz."
    case .m10, .m20:
      "WAV del discriminador FM, mono ≥48 kHz. RF inicial 25–40 kHz; conservar ráfagas y transiciones."
    case .packet300:
      "WAV de audio USB/LSB, 300 baud, shift 200 Hz (Bell 103: 1600/1800 Hz). RF inicial 2,4 kHz; canal seleccionado."
    case .packet9600:
      "WAV de discriminador FM plano, mono ≥44,1 kHz, G3RUH 9600. RF 20–25 kHz; una salida de voz filtrada pierde datos."
    case .freedv1600, .freedv700C, .freedv700D, .freedv700E:
      "WAV de audio USB/LSB, 300–2700 Hz, RF inicial 3 kHz. Modo idéntico al emisor. El motor recibe PCM mono Int16 a 8 kHz y entrega voz WAV. Sin RADE/2020."
    case .vdl2:
      "I/Q complejo VHF D8PSK: canal VDL2 de 25 kHz; tasa múltiplo de 50000, 100000 o 105000 Hz (recomendado 2,52 MS/s). No WAV AM."
    case .hfdl:
      "I/Q complejo HF con canal de 3 kHz; tasa múltiplo de 12000 Hz. Indica frecuencia central y canal exacto."
    case .adsb:
      "I/Q complejo centrado en 1090 MHz, ≥2,4 MS/s. No audio FM/AM. Una posición requiere mensajes CPR suficientes."
    case .drm:
      "WAV con IF real de DRM HF alrededor de 12 kHz, mono 48 kHz; RF 12–20 kHz. No audio AM demodulado. Motor Dream de una pasada, AAC/SBR. xHE-AAC y DRM+ no incluidos."
    }
  }
  public var sourceURL: URL {
    let link =
      switch self {
      case .ais: "https://github.com/jvde-github/AIS-catcher"
      case .sensors: "https://github.com/merbanan/rtl_433"
      case .rs41, .m10, .m20, .dfm: "https://github.com/rs1729/RS"
      case .packet300, .packet9600: "https://github.com/wb2osz/direwolf"
      case .freedv1600, .freedv700C, .freedv700D, .freedv700E: "https://github.com/drowe67/codec2"
      case .vdl2, .hfdl, .adsb: "https://github.com/airframesio/xng"
      case .drm: "https://github.com/Drm-tools/dream"
      }
    return URL(string: link)!
  }
  public func installedURL(bundle: Bundle = .main) -> URL? {
    if let bundled = bundle.url(forAuxiliaryExecutable: executableName),
      FileManager.default.isExecutableFile(atPath: bundled.path)
    {
      return bundled
    }
    for prefix in ["/opt/homebrew/bin/", "/usr/local/bin/"] {
      let url = URL(fileURLWithPath: prefix + executableName)
      if FileManager.default.isExecutableFile(atPath: url.path) { return url }
    }
    return nil
  }
}

public struct DecoderToolInput: Codable, Sendable {
  public var tool: DecoderTool
  public var file: URL
  public var format: IQSampleFormat
  public var sampleRate: Double
  public var centerHz: Double
  public var channelHz: Double
  public var inverted: Bool
  public var audioChannel: AudioChannelSelection
  public init(
    tool: DecoderTool, file: URL, format: IQSampleFormat = .cu8, sampleRate: Double = 250000,
    centerHz: Double = 433_920_000, channelHz: Double = 433_920_000,
    audioChannel: AudioChannelSelection = .channel(0), inverted: Bool = false
  ) {
    self.tool = tool
    self.file = file
    self.format = format
    self.sampleRate = sampleRate
    self.centerHz = centerHz
    self.channelHz = channelHz
    self.audioChannel = audioChannel
    self.inverted = inverted
  }
  public func validate() throws {
    guard sampleRate.isFinite, sampleRate.rounded(.towardZero) == sampleRate,
      (24000...10_000_000).contains(sampleRate)
    else { throw DecoderToolError.invalidInput }
    let values = try file.resourceValues(forKeys: [
      .isRegularFileKey, .isSymbolicLinkKey, .fileSizeKey,
    ])
    guard values.isRegularFile == true, values.isSymbolicLink != true,
      let count = values.fileSize, count > 0, count <= 100_000_000_000
    else { throw DecoderToolError.invalidInput }
    if tool.usesIQ {
      guard sampleRate.isFinite, (24000...10_000_000).contains(sampleRate), centerHz.isFinite,
        channelHz.isFinite, (10000...20_000_000_000).contains(centerHz),
        ![DecoderTool.vdl2, .hfdl, .adsb].contains(tool)
          || abs(channelHz - centerHz) < sampleRate / 2, count % format.bytesPerFrame == 0,
        !(tool == .sensors && format == .cs8)
      else { throw DecoderToolError.invalidInput }
      let f = try FileHandle(forReadingFrom: file)
      defer { try? f.close() }
      let head = try f.read(upToCount: 4)
      guard head != Data("RIFF".utf8), head != Data("RF64".utf8) else {
        throw DecoderToolError.invalidInput
      }
      if tool == .ais && (sampleRate < 96000 || abs(centerHz - 162_000_000) > 1) {
        throw DecoderToolError.invalidInput
      }
      if tool == .adsb && sampleRate < 2_400_000 { throw DecoderToolError.invalidInput }
    }
  }
  /// Call after preparation. stagedPCM is WAV for packet and raw Int16 for FreeDV.
  public func arguments(directory: URL, stagedPCM: URL? = nil) -> [String] {
    let rate = String(Int(sampleRate))
    let center = String(format: "%.9fM", centerHz / 1e6)
    let channel = String(format: "%.9fM", channelHz / 1e6)
    switch tool {
    case .ais: return ["-r", format.rawValue, file.path, "-s", rate, "-o", "5"]
    case .sensors:
      return [
        "-c", "0", "-r",
        format.rawValue + ":" + rate + "sps:" + String(Int(centerHz)) + "Hz:" + file.path, "-s",
        rate, "-f", String(centerHz), "-F", "json", "-M", "time:rel",
      ]
    case .rs41: return ["--json", "--ecc", "--crc"] + (inverted ? ["-i"] : []) + [file.path]
    case .m10, .m20, .dfm: return ["--json"] + (inverted ? ["-i"] : []) + [file.path]
    case .packet300, .packet9600:
      return ["-B", tool == .packet300 ? "300" : "9600", "-F", "0", stagedPCM?.path ?? file.path]
    case .freedv1600, .freedv700C, .freedv700D, .freedv700E:
      let mode = String(tool.rawValue.dropFirst(6))
      return [
        "--squelch", "0", mode, stagedPCM?.path ?? file.path,
        directory.appendingPathComponent("voice.s16").path,
      ]
    case .vdl2, .hfdl, .adsb:
      return [
        "--decode-threads", "2", "decode", file.path, "--format", format.rawValue, "--mode",
        tool.rawValue,
        "--sample-rate", rate, "--center-freq", center, "--channels", channel, "--json",
      ]
    case .drm:
      return [
        "--raziel-file-once", "-n", "--rxmode", "0", "-c", "0", "-p", inverted ? "1" : "0", "-m",
        "1", "-f", stagedPCM?.path ?? file.path, "-w",
        directory.appendingPathComponent("decoded.wav").path,
      ]
    }
  }
}
public enum DecoderToolError: LocalizedError {
  case invalidInput, unavailable
  case failed(String)
  case timeout
  public var errorDescription: String? {
    switch self {
    case .invalidInput:
      "Entrada incompatible: comprueba archivo, formato, tasa, canal y contrato del motor."
    case .unavailable: "Falta el ejecutable de este motor. Selecciónalo o consulta su repositorio."
    case .failed(let message): "El motor no completó el trabajo: " + message
    case .timeout: "El trabajo superó el límite de 30 minutos."
    }
  }
}
