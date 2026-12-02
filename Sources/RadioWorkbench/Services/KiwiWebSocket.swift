import Foundation
import Network
import RadioCore

/// Native WS supports public receivers without weakening App Transport Security.
/// Password-protected remote receivers use URLSession WSS and reject redirects.
final class KiwiWebSocket: @unchecked Sendable {
  private let native: NWConnection?
  private let secure: URLSessionWebSocketTask?
  private let session: URLSession?
  private let queue = DispatchQueue(label: "RAZIEL.KiwiWebSocket")

  init(url: URL) throws {
    if url.scheme == "ws" {
      let tcp = NWProtocolTCP.Options()
      tcp.connectionTimeout = 10
      let parameters = NWParameters(tls: nil, tcp: tcp)
      let websocket = NWProtocolWebSocket.Options()
      websocket.autoReplyPing = true
      websocket.maximumMessageSize = 65536
      parameters.defaultProtocolStack.applicationProtocols.insert(websocket, at: 0)
      native = NWConnection(to: .url(url), using: parameters)
      secure = nil
      session = nil
    } else if url.scheme == "wss" {
      let session = URLSession(
        configuration: .ephemeral, delegate: KiwiNoRedirect(), delegateQueue: nil)
      self.session = session
      let task = session.webSocketTask(with: url)
      task.maximumMessageSize = 65536
      secure = task
      native = nil
    } else {
      throw KiwiAudioError.configuration
    }
  }

  func resume() {
    native?.start(queue: queue)
    secure?.resume()
  }

  func send(_ message: URLSessionWebSocketTask.Message) async throws {
    if let secure {
      try await secure.send(message)
      return
    }
    guard let native else { throw KiwiAudioError.packet }
    let data: Data
    let opcode: NWProtocolWebSocket.Opcode
    switch message {
    case .string(let text):
      data = Data(text.utf8)
      opcode = .text
    case .data(let bytes):
      data = bytes
      opcode = .binary
    @unknown default: throw KiwiAudioError.packet
    }
    let metadata = NWProtocolWebSocket.Metadata(opcode: opcode)
    let context = NWConnection.ContentContext(identifier: "kiwi", metadata: [metadata])
    try await withTaskCancellationHandler {
      try await withCheckedThrowingContinuation {
        (continuation: CheckedContinuation<Void, Error>) in
        native.send(
          content: data, contentContext: context, isComplete: true,
          completion: .contentProcessed { error in
            if let error { continuation.resume(throwing: error) } else { continuation.resume() }
          })
      }
    } onCancel: {
      native.cancel()
    }
  }

  func receive() async throws -> URLSessionWebSocketTask.Message {
    if let secure { return try await secure.receive() }
    guard let native else { throw KiwiAudioError.packet }
    return try await withTaskCancellationHandler {
      try await withCheckedThrowingContinuation { continuation in
        native.receiveMessage { data, context, _, error in
          if let error {
            continuation.resume(throwing: error)
            return
          }
          let metadata =
            context?.protocolMetadata(definition: NWProtocolWebSocket.definition)
            as? NWProtocolWebSocket.Metadata
          guard metadata?.opcode != .close, let data, !data.isEmpty, data.count <= 65536 else {
            continuation.resume(throwing: KiwiAudioError.packet)
            return
          }
          if metadata?.opcode == .ping || metadata?.opcode == .pong {
            continuation.resume(returning: .data(Data("NOP".utf8)))
          } else {
            continuation.resume(returning: .data(data))
          }
        }
      }
    } onCancel: {
      native.cancel()
    }
  }

  func cancel(with code: URLSessionWebSocketTask.CloseCode, reason: Data?) {
    native?.cancel()
    secure?.cancel(with: code, reason: reason)
    session?.invalidateAndCancel()
  }
}

private final class KiwiNoRedirect: NSObject, URLSessionTaskDelegate, Sendable {
  func urlSession(
    _ session: URLSession, task: URLSessionTask,
    willPerformHTTPRedirection response: HTTPURLResponse, newRequest request: URLRequest,
    completionHandler: @escaping @Sendable (URLRequest?) -> Void
  ) {
    completionHandler(nil)
  }
}
