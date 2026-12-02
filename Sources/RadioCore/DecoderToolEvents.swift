import Foundation

/// Parses only documented field paths; arbitrary nested coordinates are never
/// treated as an aircraft/vessel position. Original JSON is preserved verbatim.
public enum DecoderToolEvents {
  public static func event(
    line: Data, tool: DecoderTool, jobID: String, index: Int, source: String, now: Date = Date()
  ) -> ReceptionEvent? {
    if [.packet300, .packet9600].contains(tool) {
      guard line.count <= 8192 else { return nil }
      let text = String(decoding: line, as: UTF8.self).replacingOccurrences(
        of: #"\x1B\[[0-?]*[ -/]*[@-~]"#, with: "", options: .regularExpression)
      guard let prefix = text.range(of: #"^\[[0-9]+\] "#, options: .regularExpression) else {
        return nil
      }
      let packet = String(text[prefix.upperBound...])
      guard packet.contains(">"), let separator = packet.firstIndex(of: ":") else { return nil }
      let station = String(packet[..<separator].split(separator: ">")[0])
      let position = APRSPositionParser.parse(packet, receivedAt: now)
      let event = ReceptionEvent(
        id: "tool|\(jobID)|\(index)", source: clip(source, bytes: 300), sourceKind: .audioFile,
        protocolName: "AX.25", entityID: clip(station, bytes: 128), receivedAt: now,
        latitude: position?.latitude, longitude: position?.longitude, message: packet,
        integrity:
          "Dire Wolf atest: FCS válido, reparación de bits desactivada (-F 0); no recalculado aquí."
      )
      return (try? event.validated(now: now)) == nil ? nil : event
    }
    guard line.count <= 8192,
      let json = try? JSONSerialization.jsonObject(with: line) as? [String: Any]
    else { return nil }
    var payload = json
    var entity: String?
    var lat: Double?
    var lon: Double?
    var observed: Date?
    var integrity = "Afirmación del motor externo; CRC no recalculado por RAZIEL."
    func string(_ object: [String: Any], _ key: String) -> String? {
      if let s = object[key] as? String { return s }
      return (object[key] as? NSNumber)?.stringValue
    }
    switch tool {
    case .ais:
      entity = string(json, "mmsi")
      if json["scaled"] as? Bool == true {
        lat = json["lat"] as? Double
        lon = json["lon"] as? Double
      }
    case .sensors:
      guard let model = string(json, "model") else { return nil }
      entity = model + " · " + (string(json, "id") ?? string(json, "channel") ?? "sin ID")
      integrity = "Reporte rtl_433; integridad específica del protocolo indicada en el JSON."
    case .rs41, .m10, .m20, .dfm:
      guard json["encrypted"] as? Bool != true else { return nil }
      entity = string(json, "id")
      lat = json["lat"] as? Double
      lon = json["lon"] as? Double
      if let sats = json["sats"] as? Int, sats < 4 {
        lat = nil
        lon = nil
      }
      if json["ref_datetime"] as? String == "UTC", let date = json["datetime"] as? String {
        observed = parseUTC(date)
      }
    case .vdl2, .hfdl, .adsb:
      guard let body = json["body"] as? [String: Any],
        let quality = json["decode"] as? [String: Any], quality["crc_ok"] as? Bool == true
      else { return nil }
      payload = body
      entity = string(body, "icao") ?? string(body, "tail") ?? string(body, "flight")
      if tool == .adsb {
        lat = body["lat"] as? Double
        lon = body["lon"] as? Double
      }
      integrity = "El motor xng indica CRC/FCS válido; no recalculado aquí."
    default: return nil
    }
    if let a = lat, let b = lon, RadioLocation(latitude: a, longitude: b) == nil {
      lat = nil
      lon = nil
    }
    if (lat == nil) != (lon == nil) {
      lat = nil
      lon = nil
    }
    let text = String(decoding: line, as: UTF8.self)
    let fallback = (payload["type"] as? String ?? tool.rawValue)
    let event = ReceptionEvent(
      id: "tool|\(jobID)|\(index)", source: clip(source, bytes: 300),
      sourceKind: tool.usesIQ ? .iqFile : .audioFile,
      protocolName: tool.rawValue.uppercased(), entityID: clip(entity ?? fallback, bytes: 128),
      receivedAt: now,
      observedAt: observed, latitude: lat, longitude: lon, message: text, integrity: integrity)
    return (try? event.validated(now: now)) == nil ? nil : event
  }
  private static func clip(_ text: String, bytes: Int) -> String {
    var value = String(text.prefix(bytes))
    while value.utf8.count > bytes { value.removeLast() }
    return value
  }
  private static func parseUTC(_ text: String) -> Date? {
    let formatter = ISO8601DateFormatter()
    formatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
    return formatter.date(from: text) ?? ISO8601DateFormatter().date(from: text)
  }
}
