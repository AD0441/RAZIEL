import Foundation

public struct KiwiConfiguration: Sendable {
  public var endpoint: String = ""
  public var frequencyKHz = 7100.0
  public var modulation: KiwiModulation = .usb
  public var lowCut = 300
  public var highCut = 2700
  public var password = ""
  public init() {}
  public mutating func applyModulationPreset() {
    switch modulation {
    case .usb:
      lowCut = 300
      highCut = 2700
    case .lsb:
      lowCut = -2700
      highCut = -300
    case .am:
      lowCut = -4900
      highCut = 4900
    case .cw:
      lowCut = 300
      highCut = 700
    case .nbfm:
      lowCut = -6000
      highCut = 6000
    }
  }
  public func websocketURL(session: UInt64) throws -> URL {
    guard var parts = URLComponents(string: endpoint),
      ["wss", "https", "ws", "http"].contains(parts.scheme ?? ""),
      let host = parts.host, !host.isEmpty, parts.user == nil, parts.password == nil,
      parts.query == nil, parts.fragment == nil,
      parts.path.isEmpty || parts.path == "/", frequencyKHz.isFinite,
      (0...32000).contains(frequencyKHz),
      (-6000...6000).contains(lowCut), (-6000...6000).contains(highCut), lowCut < highCut,
      password.utf8.count <= 256,
      password.unicodeScalars.allSatisfy({ !CharacterSet.controlCharacters.contains($0) }),
      parts.port == nil || (1...65535).contains(parts.port!)
    else { throw KiwiAudioError.configuration }
    // Public receivers may use WS; remote passwords require TLS.
    if ["ws", "http"].contains(parts.scheme!)
      && !password.isEmpty && !["127.0.0.1", "localhost", "[::1]", "::1"].contains(host)
    {
      throw KiwiAudioError.tls
    }
    parts.scheme = ["http", "ws"].contains(parts.scheme!) ? "ws" : "wss"
    parts.path = "/\(session)/SND"
    guard let url = parts.url else { throw KiwiAudioError.configuration }
    return url
  }
  public var authenticationCommand: String {
    let safe = CharacterSet.alphanumerics.union(CharacterSet(charactersIn: "-._~"))
    let encoded = password.addingPercentEncoding(withAllowedCharacters: safe) ?? ""
    return password.isEmpty ? "SET auth t=kiwi p=" : "SET auth t=prot p=\(encoded)"
  }
  public var setupCommands: [String] {
    [
      "SET compression=0",
      "SET mod=\(modulation.rawValue) low_cut=\(lowCut) high_cut=\(highCut) freq=\(String(format:"%.3f",locale:Locale(identifier:"en_US_POSIX"),frequencyKHz))",
      "SET agc=1 hang=0 thresh=-100 slope=6 decay=1000 manGain=50", "SET squelch=0 max=0",
      "SET gen=0 mix=-1", "SET ident_user=RAZIEL", "SET keepalive",
    ]
  }
}
public enum KiwiModulation: String, CaseIterable, Identifiable, Sendable {
  case usb, lsb, am, cw, nbfm
  public var id: String { rawValue }
}
public enum KiwiAudioError: LocalizedError {
  case configuration, tls, packet, compressed, discontinuity
  case server(String)
  public var errorDescription: String? {
    switch self {
    case .configuration:
      "Completa la URL KiwiSDR, frecuencia y límites del filtro de audio válidos."
    case .tls:
      "Para enviar una contraseña a un KiwiSDR remoto usa HTTPS/WSS con TLS. Los receptores públicos sin contraseña admiten HTTP/WS."
    case .packet: "Paquete KiwiSDR inválido, estéreo/IQ o tasa incompatible."
    case .compressed: "El servidor no aceptó PCM sin compresión. No se entrega ADPCM como audio."
    case .discontinuity:
      "KiwiSDR perdió la continuidad de paquetes. Se detuvo la recepción; vuelve a conectar."
    case .server(let text): "KiwiSDR: " + text
    }
  }
}
public enum KiwiMessage: Sendable {
  case parameters([String: String])
  case audio(samples: [Float], rssiDBm: Double)
  case other
}
/// Kiwi SND uses a 7-byte header after its 3-byte tag, then Int16 big-endian.
/// No IQ, stereo, ADPCM or sequence gaps are silently accepted as PCM.
public struct KiwiPCMParser: Sendable {
  private var previous: UInt32?
  public init() {}
  public mutating func consume(_ data: Data) throws -> KiwiMessage {
    guard data.count >= 3, data.count <= 65536 else { throw KiwiAudioError.packet }
    let bytes = [UInt8](data)
    let tag = String(decoding: bytes.prefix(3), as: UTF8.self)
    if tag == "MSG" {
      guard bytes.count >= 4 else { throw KiwiAudioError.packet }
      let text = String(decoding: bytes.dropFirst(4), as: UTF8.self)
      var values: [String: String] = [:]
      for part in text.split(separator: " ") {
        let pair = part.split(separator: "=", maxSplits: 1, omittingEmptySubsequences: false)
        if pair.count == 2 {
          values[String(pair[0])] = String(pair[1]).removingPercentEncoding ?? String(pair[1])
        }
      }
      for key in ["too_busy", "down", "inactivity_timeout", "ip_limit"] where values[key] != nil {
        throw KiwiAudioError.server(key)
      }
      if let bad = values["badp"], bad != "0" {
        throw KiwiAudioError.server("Acceso rechazado; comprueba la contraseña o disponibilidad.")
      }
      return .parameters(values)
    }
    guard tag == "SND" else { return .other }
    guard bytes.count > 10, (bytes.count - 10) % 2 == 0, bytes[3] & 0x08 == 0 else {
      throw KiwiAudioError.packet
    }
    guard bytes[3] & 0x10 == 0 else { throw KiwiAudioError.compressed }
    let seq =
      UInt32(bytes[4]) | UInt32(bytes[5]) << 8 | UInt32(bytes[6]) << 16 | UInt32(bytes[7]) << 24
    if let previous, seq != previous &+ 1 { throw KiwiAudioError.discontinuity }
    previous = seq
    let meter = UInt16(bytes[8]) << 8 | UInt16(bytes[9])
    let little = bytes[3] & 0x80 != 0
    var samples: [Float] = []
    samples.reserveCapacity((bytes.count - 10) / 2)
    for i in stride(from: 10, to: bytes.count, by: 2) {
      let raw =
        little
        ? UInt16(bytes[i + 1]) << 8 | UInt16(bytes[i])
        : UInt16(bytes[i]) << 8 | UInt16(bytes[i + 1])
      samples.append(Float(Int16(bitPattern: raw)) / 32768)
    }
    return .audio(samples: samples, rssiDBm: Double(meter) / 10 - 127)
  }
}
