import Foundation
import RadioCore

actor KiwiAudioInput {
  private var socket: KiwiWebSocket?, task: Task<Void, Never>?,
    keepalive: Task<Void, Never>?
  private var token: UUID?, ring: AudioSampleRing?
  private var lastAudio = 0.0
  func start(
    configuration: KiwiConfiguration, token: UUID,
    notice: @escaping @Sendable (String) async -> Void
  ) async throws -> (ring: AudioSampleRing, sampleRate: Double, channels: Int) {
    try Task.checkCancellation()
    stopCurrent()
    let url = try configuration.websocketURL(session: UInt64(Date().timeIntervalSince1970 * 1000))
    let socket = try KiwiWebSocket(url: url)
    self.socket = socket
    self.token = token
    socket.resume()
    let timeout = Task {
      try? await Task.sleep(for: .seconds(12))
      if !Task.isCancelled { socket.cancel(with: .goingAway, reason: nil) }
    }
    defer { timeout.cancel() }
    do {
      let auth = configuration.authenticationCommand
      try await socket.send(.string(auth))
      var parser = KiwiPCMParser()
      var rate: Double?
      while rate == nil {
        let message = try await socket.receive()
        let data = Self.bytes(message)
        if case .parameters(let values) = try parser.consume(data) {
          if let value = values["audio_rate"], let hz = Int(value), (4000...48000).contains(hz) {
            try await socket.send(.string("SET AR OK in=\(hz) out=\(hz)"))
          }
          if let value = values["sample_rate"], let hz = Double(value), hz.isFinite,
            (4000...48000).contains(hz)
          {
            rate = hz
          }
        }
      }
      for command in configuration.setupCommands { try await socket.send(.string(command)) }
      try Task.checkCancellation()
      guard self.token == token else { throw CancellationError() }
      let ring = try AudioSampleRing(capacity: 131072)
      self.ring = ring
      lastAudio = ProcessInfo.processInfo.systemUptime
      task = Task {
        await self.receive(
          socket: socket, parser: parser, ring: ring, sampleRate: rate!, token: token,
          notice: notice)
      }
      keepalive = Task {
        while !Task.isCancelled {
          do {
            try await Task.sleep(for: .seconds(5))
            try Task.checkCancellation()
            if ProcessInfo.processInfo.systemUptime - self.lastAudio > 15 {
              await notice("KiwiSDR dejó de enviar audio durante 15 segundos.")
              socket.cancel(with: .goingAway, reason: nil)
              return
            }
            try await socket.send(.string("SET keepalive"))
          } catch {
            socket.cancel(with: .goingAway, reason: nil)
            return
          }
        }
      }
      return (ring, rate!, 1)
    } catch {
      if self.token == token { stopCurrent() }
      throw error
    }
  }
  private static func bytes(_ message: URLSessionWebSocketTask.Message) -> Data {
    switch message {
    case .data(let data): data
    case .string(let text): Data(text.utf8)
    @unknown default: Data()
    }
  }
  private func receive(
    socket: KiwiWebSocket, parser: KiwiPCMParser, ring: AudioSampleRing,
    sampleRate: Double, token: UUID, notice: @escaping @Sendable (String) async -> Void
  ) async {
    var parser = parser
    var started = false
    var compressedCount = 0
    defer { ring.finish() }
    do {
      while !Task.isCancelled {
        let data = Self.bytes(try await socket.receive())
        guard self.token == token, !Task.isCancelled else { return }
        do {
          switch try parser.consume(data) {
          case .audio(let samples, _):
            started = true
            lastAudio = ProcessInfo.processInfo.systemUptime
            ring.writeMono(samples)
          case .parameters(let values):
            if let value = values["sample_rate"], Double(value) != sampleRate {
              throw KiwiAudioError.packet
            }
          case .other: break
          }
        } catch KiwiAudioError.compressed where !started && compressedCount < 10 {
          compressedCount += 1
        }
      }
    } catch {
      if self.token == token, !Task.isCancelled { await notice(error.localizedDescription) }
    }
    if self.token == token {
      self.socket?.cancel(with: .goingAway, reason: nil)
      keepalive?.cancel()
    }
  }
  func stop(token: UUID) { if self.token == token { stopCurrent() } }
  private func stopCurrent() {
    token = nil
    task?.cancel()
    keepalive?.cancel()
    socket?.cancel(with: .goingAway, reason: nil)
    ring?.finish()
    ring = nil
    socket = nil
    task = nil
    keepalive = nil
  }
}
