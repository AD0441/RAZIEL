import Foundation

public enum FldigiReceiveMode: String, CaseIterable, Sendable, Identifiable {
  case thor4 = "THOR4"
  case thor8 = "THOR8"
  case thor11 = "THOR11"
  case thor16 = "THOR16"
  case thor22 = "THOR22"
  case mfsk4 = "MFSK4"
  case mfsk8 = "MFSK8"
  case mfsk16 = "MFSK16"
  case mfsk32 = "MFSK32"
  case mfsk64 = "MFSK64"
  case domino4 = "DOMINOEX4"
  case domino5 = "DOMINOEX5"
  case domino8 = "DOMINOEX8"
  case domino11 = "DOMINOEX11"
  case domino16 = "DOMINOEX16"
  case domino22 = "DOMINOEX22"
  public var id: String { rawValue }
  public var commandName: String {
    switch self {
    case .domino4: "DOMEX4"
    case .domino5: "DOMEX5"
    case .domino8: "DOMEX8"
    case .domino11: "DOMX11"
    case .domino16: "DOMX16"
    case .domino22: "DOMX22"
    default: rawValue
    }
  }
}
public enum FldigiReceiverError: LocalizedError {
  case endpoint, response
  case fault(String)
  public var errorDescription: String? {
    switch self {
    case .endpoint: "Usa XML-RPC local de fldigi: http://127.0.0.1:7362/RPC2."
    case .response: "Respuesta XML-RPC inválida o demasiado grande."
    case .fault(let text): "fldigi: " + text
    }
  }
}
private final class RPCValueParser: NSObject, XMLParserDelegate {
  var rootValid = false
  var element = "", value = "", scalar = "", fault = false
  func parser(
    _ parser: XMLParser, didStartElement name: String, namespaceURI: String?,
    qualifiedName: String?, attributes: [String: String]
  ) {
    if name == "methodResponse" { rootValid = true }
    element = name
    if name == "fault" { fault = true }
    if ["string", "base64", "int", "i4", "boolean", "double"].contains(name) {
      scalar = name
      value = ""
    }
  }
  func parser(_ parser: XMLParser, foundCharacters text: String) {
    if ["string", "base64", "int", "i4", "boolean", "double"].contains(element) { value += text }
  }
  func parser(
    _ parser: XMLParser, didEndElement name: String, namespaceURI: String?, qualifiedName: String?
  ) { element = "" }
}
public struct FldigiReceiver: Sendable {
  public let endpoint: URL
  public init(endpoint: URL) throws {
    guard endpoint.scheme == "http",
      ["127.0.0.1", "localhost", "[::1]", "::1"].contains(endpoint.host ?? ""),
      endpoint.user == nil, endpoint.password == nil, endpoint.query == nil,
      endpoint.fragment == nil,
      (1...65535).contains(endpoint.port ?? 80)
    else { throw FldigiReceiverError.endpoint }
    self.endpoint = endpoint
  }
  public enum Method: Sendable {
    case version, disableTX
    case mode(FldigiReceiveMode)
    case carrier(Int)
    case read
    var name: String {
      switch self {
      case .version: "fldigi.version"
      case .disableTX: "main.rx_only"
      case .mode: "modem.set_by_name"
      case .carrier: "modem.set_carrier"
      case .read: "rx.get_data"
      }
    }
  }
  public static func requestBody(_ method: Method) throws -> Data {
    let params: String
    switch method {
    case .mode(let mode):
      params = "<param><value><string>\(mode.commandName)</string></value></param>"
    case .carrier(let hz):
      guard (100...3500).contains(hz) else { throw RadioError.invalidSettings }
      params = "<param><value><int>\(hz)</int></value></param>"
    default: params = ""
    }
    return Data(
      "<?xml version=\"1.0\"?><methodCall><methodName>\(method.name)</methodName><params>\(params)</params></methodCall>"
        .utf8)
  }
  public static func parseResponse(_ data: Data) throws -> String {
    guard data.count <= 1_048_576 else { throw FldigiReceiverError.response }
    let delegate = RPCValueParser()
    let parser = XMLParser(data: data)
    parser.shouldResolveExternalEntities = false
    parser.delegate = delegate
    guard parser.parse(), delegate.rootValid else { throw FldigiReceiverError.response }
    if delegate.fault { throw FldigiReceiverError.fault(String(delegate.value.prefix(500))) }
    if delegate.scalar == "base64" {
      guard let bytes = Data(base64Encoded: delegate.value, options: .ignoreUnknownCharacters)
      else { throw FldigiReceiverError.response }
      return String(data: bytes, encoding: .utf8) ?? String(decoding: bytes, as: UTF8.self)
    }
    return delegate.value
  }
  public func call(_ method: Method) async throws -> String {
    var request = URLRequest(url: endpoint, timeoutInterval: 5)
    request.httpMethod = "POST"
    request.setValue("text/xml", forHTTPHeaderField: "Content-Type")
    request.httpBody = try Self.requestBody(method)
    let session = URLSession(
      configuration: .ephemeral, delegate: FldigiNoRedirect(), delegateQueue: nil)
    defer { session.invalidateAndCancel() }
    let (bytes, response) = try await session.bytes(for: request)
    guard let http = response as? HTTPURLResponse, http.statusCode == 200,
      http.url == endpoint
    else { throw FldigiReceiverError.response }
    guard response.expectedContentLength <= 1_048_576 else { throw FldigiReceiverError.response }
    var data = Data()
    for try await byte in bytes {
      guard data.count < 1_048_576 else { throw FldigiReceiverError.response }
      data.append(byte)
    }
    return try Self.parseResponse(data)
  }
}

private final class FldigiNoRedirect: NSObject, URLSessionTaskDelegate, Sendable {
  func urlSession(
    _ session: URLSession, task: URLSessionTask,
    willPerformHTTPRedirection response: HTTPURLResponse, newRequest request: URLRequest,
    completionHandler: @escaping @Sendable (URLRequest?) -> Void
  ) {
    completionHandler(nil)
  }
}
