import Foundation
import RadioCore
import Testing

@testable import RadioWorkbench

struct KiwiConnectionTests {
  @Test(.timeLimit(.minutes(1))) func loopbackWebSocketHandshakeFeedsPCMAndReleasesConnection()
    async throws
  {
    let root = FileManager.default.temporaryDirectory.appendingPathComponent(
      "raziel-kiwi-" + UUID().uuidString)
    try FileManager.default.createDirectory(at: root, withIntermediateDirectories: true)
    let process = Process()
    defer {
      if process.isRunning { process.terminate() }
      try? FileManager.default.removeItem(at: root)
    }
    let script = #"""
      import socket, hashlib, base64, struct, sys, pathlib, time
      s=socket.socket();s.bind(('127.0.0.1',0));s.listen(1);s.settimeout(10)
      pathlib.Path(sys.argv[1]).write_text(str(s.getsockname()[1]))
      c,_=s.accept();c.settimeout(10)
      f=c.makefile('rb');header=b''
      while not header.endswith(b'\r\n\r\n'): header+=f.read(1)
      key=next(x.split(b':',1)[1].strip() for x in header.split(b'\r\n') if x.lower().startswith(b'sec-websocket-key:'))
      accept=base64.b64encode(hashlib.sha1(key+b'258EAFA5-E914-47DA-95CA-C5AB0DC85B11').digest())
      c.sendall(b'HTTP/1.1 101 Switching Protocols\r\nUpgrade: websocket\r\nConnection: Upgrade\r\nSec-WebSocket-Accept: '+accept+b'\r\n\r\n')
      def receive():
       h=f.read(2)
       if len(h)!=2: return b''
       n=h[1]&127
       if n==126:n=struct.unpack('>H',f.read(2))[0]
       if n==127:n=struct.unpack('>Q',f.read(8))[0]
       mask=f.read(4) if h[1]&128 else b''
       payload=f.read(n)
       return bytes(x^mask[i%4] for i,x in enumerate(payload)) if mask else payload
      def send(data):
       c.sendall(bytes([0x82,len(data)])+data)
      assert receive()==b'SET auth t=kiwi p='
      send(b'MSG\x00audio_rate=12000 sample_rate=12000')
      commands=[receive() for _ in range(8)]
      assert b'SET AR OK in=12000 out=12000' in commands
      assert b'SET compression=0' in commands
      send(b'SND'+bytes([0])+struct.pack('<I',1)+bytes([3,232])+struct.pack('>hhh',16384,-16384,0))
      while receive():pass
      c.close();s.close()
      """#
    let scriptURL = root.appendingPathComponent("server.py")
    let portURL = root.appendingPathComponent("port")
    try script.write(to: scriptURL, atomically: true, encoding: .utf8)
    process.executableURL = URL(fileURLWithPath: "/usr/bin/python3")
    process.arguments = [scriptURL.path, portURL.path]
    process.standardInput = FileHandle.nullDevice
    process.standardOutput = FileHandle.nullDevice
    process.standardError = FileHandle.nullDevice
    try process.run()
    for _ in 0..<100 where !FileManager.default.fileExists(atPath: portURL.path) {
      try await Task.sleep(for: .milliseconds(20))
    }
    let port = try String(contentsOf: portURL, encoding: .utf8)
    let input = KiwiAudioInput()
    let token = UUID()
    var configuration = KiwiConfiguration()
    configuration.endpoint = "http://127.0.0.1:" + port
    let stream = try await input.start(configuration: configuration, token: token) { _ in }
    #expect(stream.sampleRate == 12000 && stream.channels == 1)
    for _ in 0..<100 where stream.ring.written < 3 { try await Task.sleep(for: .milliseconds(20)) }
    var buffer = [Float](repeating: 0, count: 3)
    #expect(stream.ring.read(into: &buffer) == 3)
    #expect(buffer == [0.5, -0.5, 0])
    // A cancelled startup must not close the currently active receiver.
    let stale = Task {
      while !Task.isCancelled { await Task.yield() }
      return try await input.start(configuration: KiwiConfiguration(), token: UUID()) { _ in }
    }
    stale.cancel()
    await #expect(throws: CancellationError.self) { try await stale.value }
    #expect(!stream.ring.isFinished)
    await input.stop(token: token)
    #expect(stream.ring.isFinished)
  }
}
