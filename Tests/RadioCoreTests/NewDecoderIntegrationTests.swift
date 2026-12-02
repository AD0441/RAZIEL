import Foundation
import Testing

@testable import RadioCore
@testable import RadioWorkbench

@Suite struct NewDecoderIntegrationTests {
  @Test func oliviaRetainsLegacySettingsAndRejectsBandEdges() throws {
    let legacy = try JSONDecoder().decode(DecoderSettings.self, from: Data("{}".utf8))
    #expect(legacy.oliviaVariant == .t8b500)
    var settings = legacy
    settings.frequency = 1500
    for variant in OliviaVariant.allCases {
      settings.oliviaVariant = variant
      try settings.validated(sampleRate: 48000, mode: .olivia)
      let copy = try JSONDecoder().decode(
        DecoderSettings.self, from: JSONEncoder().encode(settings))
      #expect(copy.oliviaVariant == variant)
    }
    settings.frequency = 3800
    #expect(throws: RadioError.self) { try settings.validated(sampleRate: 8000, mode: .olivia) }
    #expect(RadioMode.olivia.engineSampleRate == 8000)
  }
  @Test func oliviaDecodesWAVAndDoesNotInventAfterTransmission() throws {
    let file = try #require(
      Bundle.module.url(
        forResource: "olivia_8_500_8000_synthetic", withExtension: "wav", subdirectory: "Fixtures"))
    let reader = try AudioFileReader(url: file)
    var settings = DecoderSettings()
    settings.frequency = 1500
    let engine = try ExternalAudioEngine(mode: .olivia, settings: settings)
    defer { engine.cancel() }
    while let samples = try reader.next() { try engine.write(samples) }
    for _ in 0..<40 { try engine.write([Float](repeating: 0, count: 4000)) }
    let result = try engine.finish()
    #expect(result.text == "RAZIEL OLIVIA TEST 73 RAZIEL OLIVIA TEST 73\n")
    #expect(result.records.allSatisfy { $0.crcValid == nil && $0.snrDB == nil })
  }
  @Test func oliviaUsesNormalFileAndOpenAudioRoutes() async throws {
    let file = try #require(
      Bundle.module.url(
        forResource: "olivia_8_500_8000_synthetic", withExtension: "wav", subdirectory: "Fixtures"))
    var settings = DecoderSettings()
    settings.frequency = 1500
    let expected = "RAZIEL OLIVIA TEST 73 RAZIEL OLIVIA TEST 73\n"
    let worker = RadioWorker()
    let output = OliviaWorkerOutput()
    try await worker.decodeFile(url: file, mode: .olivia, settings: settings) {
      await output.accept($0)
    }
    #expect(await output.text == expected)
    let ring = try AudioSampleRing(capacity: 1_048_576)
    let live = OliviaWorkerOutput()
    let reader = try AudioFileReader(url: file)
    while let samples = try reader.next() { ring.writeMono(samples) }
    let task = Task {
      try await worker.decodeLive(
        ring: ring, sampleRate: reader.sampleRate, mode: .olivia, settings: settings
      ) { await live.accept($0) }
    }
    defer {
      task.cancel()
      ring.finish()
    }
    for _ in 0..<100 {
      if await live.text == expected { break }
      try await Task.sleep(for: .milliseconds(50))
    }
    #expect(await live.text == expected && !ring.isFinished)
    ring.finish()
    try await task.value
    #expect(await live.finished)
  }
  @Test func oliviaSilenceAndNoiseProduceNoText() throws {
    var settings = DecoderSettings()
    settings.frequency = 1500
    let engine = try ExternalAudioEngine(mode: .olivia, settings: settings)
    defer { engine.cancel() }
    for _ in 0..<20 { try engine.write([Float](repeating: 0, count: 8000)) }
    var seed: UInt64 = 41
    for _ in 0..<30 {
      let noise = (0..<8000).map { _ -> Float in
        seed = seed &* 6_364_136_223_846_793_005 &+ 1
        return (Float(seed >> 40) / Float(1 << 24) - 0.5) * 0.8
      }
      try engine.write(noise)
    }
    #expect(try engine.finish().text.isEmpty)
  }
  @Test func gdalCellsAndNodeAlignmentPreserveHGTGeoreferencing() throws {
    let origin = try #require(RadioLocation(latitude: -33.4, longitude: -70.6))
    let cells = try GDALTerrainImporter.cells(origin: origin, radiusKm: 5)
    #expect(cells.contains(HGTCell(south: -34, west: -71)))
    let args = GDALTerrainImporter.warpArguments(
      input: URL(fileURLWithPath: "/tmp/dem.tif"), cell: HGTCell(south: -34, west: -71),
      temporary: URL(fileURLWithPath: "/tmp/job/staging.tif"))
    #expect(args.contains("3601") && args.contains("-32768") && args.contains("EPSG:4326"))
    let edge = try #require(RadioLocation(latitude: 0, longitude: 179.99))
    #expect(throws: TerrainDEMError.self) {
      try GDALTerrainImporter.cells(origin: edge, radiusKm: 50)
    }
  }
  @Test func hgtRidgeChangesTheActualITMResult() async throws {
    let folder = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
    try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
    defer { try? FileManager.default.removeItem(at: folder) }
    var data = Data(repeating: 0, count: 1201 * 1201 * 2)
    for row in 0..<1201 {
      for col in 595...605 {
        let i = 2 * (row * 1201 + col)
        data[i] = 3
        data[i + 1] = 132
      }
    }
    try data.write(to: folder.appendingPathComponent("S34W071.hgt"))
    let origin = try #require(RadioLocation(latitude: -33.4, longitude: -70.6))
    let east = try #require(RadioLocation(latitude: -33.4, longitude: -70.4))
    let west = try #require(RadioLocation(latitude: -33.4, longitude: -70.8))
    let layout = try TerrainCoverageLayout(origin: origin, radiusKm: 20, side: 17)
    let service = TerrainDEMService(
      cacheURL: folder, transport: { _ in throw URLError(.cannotConnectToHost) })
    await service.useLocalDirectory(folder)
    let mosaic = try await service.load(keys: layout.suitableTileKeys)
    let eastProfile = try mosaic.profile(from: origin, to: east)
    let westProfile = try mosaic.profile(from: origin, to: west)
    #expect((eastProfile.elevationsMeters.max() ?? 0) > 850)
    #expect((westProfile.elevationsMeters.max() ?? 0) < 1)
    let native = try TerrainITMNative()
    let input = TerrainITMInput(frequencyMHz: 144.39, txHeightMeters: 10, rxHeightMeters: 2)
    let shadow = try native.predict(
      input: input, elevations: eastProfile.elevationsMeters,
      spacingMeters: eastProfile.resolutionMeters)
    let clear = try native.predict(
      input: input, elevations: westProfile.elevationsMeters,
      spacingMeters: westProfile.resolutionMeters)
    #expect(shadow.receivedPowerDBm < clear.receivedPowerDBm - 20)
  }
  @Test func kiwiModeChangesApplyCorrectAudioPassbands() {
    var config = KiwiConfiguration()
    config.modulation = .lsb
    config.applyModulationPreset()
    #expect(config.lowCut == -2700 && config.highCut == -300)
    config.modulation = .am
    config.applyModulationPreset()
    #expect(config.lowCut < 0 && config.highCut > 0)
  }
  @Test func srtmNodesHaveCorrectOrderDatumAndNodata() throws {
    var data = Data(repeating: 0, count: 1201 * 1201 * 2)
    func put(_ row: Int, _ col: Int, _ value: Int16) {
      let u = UInt16(bitPattern: value)
      let i = 2 * (row * 1201 + col)
      data[i] = UInt8(u >> 8)
      data[i + 1] = UInt8(u & 255)
    }
    put(0, 0, 100)
    put(0, 1, 200)
    put(1, 0, 300)
    put(1, 1, 400)
    put(1200, 1200, 900)
    let tile = try SRTMTile(data: data)
    #expect(tile.elevation(latitude: 1, longitude: 0, south: 0, west: 0) == 100)
    #expect(tile.elevation(latitude: 0, longitude: 1, south: 0, west: 0) == 900)
    let interpolated = try #require(
      tile.elevation(latitude: 1 - 0.5 / 1200, longitude: 0.5 / 1200, south: 0, west: 0))
    #expect(abs(interpolated - 250) < 0.001)
    put(0, 1, .min)
    let missing = try SRTMTile(data: data)
    #expect(
      missing.elevation(latitude: 1 - 0.5 / 1200, longitude: 0.5 / 1200, south: 0, west: 0) == nil)
    #expect(missing.elevation(latitude: 1, longitude: 0, south: 0, west: 0) == 100)
    #expect(throws: SRTMTerrainError.self) { try SRTMTile(data: Data(repeating: 0, count: 100)) }
    #expect(SRTMDirectory.filename(south: -34, west: -71) == "S34W071.hgt")
  }
  @Test func localDEMMissingTileNeverFetchesNetwork() async throws {
    let folder = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
    try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
    defer { try? FileManager.default.removeItem(at: folder) }
    let service = TerrainDEMService(
      cacheURL: folder, transport: { _ in throw URLError(.cannotConnectToHost) })
    await service.useLocalDirectory(folder)
    let mosaic = try await service.load(keys: [TerrainTileKey(zoom: 1, x: 0, y: 0)])
    #expect(mosaic.tiles.isEmpty && mosaic.missingTiles == 1)
    #expect(mosaic.sourceLabel.contains("SRTM HGT"))
  }
  @Test func toolAdaptersValidateIntegrityLocationsAndProvenance() throws {
    let bad = Data(
      #"{"body":{"icao":"ABCDEF","lat":-33.4,"lon":-70.6},"decode":{"crc_ok":false}}"#.utf8)
    #expect(
      DecoderToolEvents.event(line: bad, tool: .adsb, jobID: "test", index: 0, source: "synthetic")
        == nil)
    let good = Data(
      #"{"body":{"type":"mode_s","icao":"ABCDEF","lat":-33.4,"lon":-70.6},"decode":{"crc_ok":true}}"#
        .utf8)
    let event = try #require(
      DecoderToolEvents.event(line: good, tool: .adsb, jobID: "test", index: 1, source: "synthetic")
    )
    #expect(event.sourceKind == .iqFile && event.entityID == "ABCDEF" && event.observedAt == nil)
    #expect(event.latitude == -33.4 && event.longitude == -70.6)
    let ais = Data(#"{"mmsi":123456789,"lat":91,"lon":181}"#.utf8)
    #expect(
      DecoderToolEvents.event(line: ais, tool: .ais, jobID: "test", index: 2, source: "synthetic")?
        .location == nil)
    let sensor = Data(#"{"model":"Weather-Test","id":42,"temperature_C":21.5,"humidity":61}"#.utf8)
    let weather = try #require(
      DecoderToolEvents.event(
        line: sensor, tool: .sensors, jobID: "test", index: 3, source: "synthetic"))
    #expect(
      weather.location == nil && weather.message.contains("21.5") && weather.entityID.contains("42")
    )
    let sonde = Data(
      #"{"type":"RS41","id":"TEST","lat":1,"lon":2,"sats":7,"datetime":"2015-08-02T11:59:26.000Z","ref_datetime":"GPS"}"#
        .utf8)
    #expect(
      DecoderToolEvents.event(
        line: sonde, tool: .rs41, jobID: "test", index: 4, source: "synthetic")?.observedAt == nil)
  }
  @Test func toolArgumentsCannotTurnAFileJobIntoDeviceOrNetworkInput() throws {
    let file = URL(fileURLWithPath: "/tmp/recording;no-shell.cu8")
    let dir = URL(fileURLWithPath: "/tmp/job")
    for tool in DecoderTool.allCases {
      let input = DecoderToolInput(tool: tool, file: file)
      let args = input.arguments(directory: dir)
      #expect(!args.contains("listen") && !args.contains("--feed") && !args.contains("-d"))
      #expect(args.contains(where: { $0.contains(file.path) }))
    }
    #expect(
      DecoderToolInput(tool: .packet9600, file: file).arguments(directory: dir).prefix(4) == [
        "-B", "9600", "-F", "0",
      ])
  }
  @Test func kiwiParsesSignedPCMAndRejectsCompressionAndSequenceGap() throws {
    var parser = KiwiPCMParser()
    let packet = Data([83, 78, 68, 0, 1, 0, 0, 0, 3, 232, 0x80, 0, 0x7f, 0xff, 0, 0])
    guard case .audio(let samples, let meter) = try parser.consume(packet) else {
      Issue.record("No audio")
      return
    }
    #expect(samples.count == 3 && samples[0] == -1 && samples[1] > 0.99 && samples[2] == 0)
    #expect(meter == -27)
    var gap = packet
    gap[4] = 3
    #expect(throws: KiwiAudioError.self) { try parser.consume(gap) }
    var compressed = packet
    compressed[3] = 16
    #expect(throws: KiwiAudioError.self) {
      var p = KiwiPCMParser()
      return try p.consume(compressed)
    }
    var stereo = packet
    stereo[3] = 8
    #expect(throws: KiwiAudioError.self) {
      var p = KiwiPCMParser()
      return try p.consume(stereo)
    }
  }
  @Test func kiwiValidatesEndpointAndParsesServerRejection() throws {
    var config = KiwiConfiguration()
    config.endpoint = "https://receiver.example:443"
    #expect(
      try config.websocketURL(session: 123).absoluteString == "wss://receiver.example:443/123/SND")
    config.endpoint = "http://receiver.example:8073"
    #expect(try config.websocketURL(session: 1).scheme == "ws")
    config.password = "remote secret"
    #expect(throws: KiwiAudioError.self) { try config.websocketURL(session: 1) }
    #expect(config.authenticationCommand == "SET auth t=prot p=remote%20secret")
    config.endpoint = "https://receiver.example"
    config.password = "bad\nSET command"
    #expect(throws: KiwiAudioError.self) { try config.websocketURL(session: 1) }
    var parser = KiwiPCMParser()
    #expect(throws: KiwiAudioError.self) { try parser.consume(Data("MSG\0badp=1".utf8)) }
    guard
      case .parameters(let values) = try parser.consume(
        Data("MSG\0sample_rate=12000 audio_rate=12000".utf8))
    else {
      Issue.record("No parameters")
      return
    }
    #expect(values["sample_rate"] == "12000")
  }
  @Test func fldigiReceiveMethodsMatchUpstreamAndDecodeBase64() throws {
    let body = String(decoding: try FldigiReceiver.requestBody(.mode(.domino11)), as: UTF8.self)
    #expect(body.contains("DOMX11") && body.contains("modem.set_by_name"))
    #expect(
      String(decoding: try FldigiReceiver.requestBody(.disableTX), as: UTF8.self).contains(
        "main.rx_only"))
    let response = Data(
      "<methodResponse><params><param><value><base64>Q1EgUkFaSUVM</base64></value></param></params></methodResponse>"
        .utf8)
    #expect(try FldigiReceiver.parseResponse(response) == "CQ RAZIEL")
    let fault = Data(
      "<methodResponse><fault><value><struct><member><name>faultString</name><value><string>No such modem</string></value></member></struct></value></fault></methodResponse>"
        .utf8)
    #expect(throws: FldigiReceiverError.self) { try FldigiReceiver.parseResponse(fault) }
    #expect(throws: FldigiReceiverError.self) {
      try FldigiReceiver(endpoint: URL(string: "http://example.com:7362")!)
    }
  }
}

private actor OliviaWorkerOutput {
  var text = ""
  var finished = false
  func accept(_ update: RadioUpdate) {
    text = update.text
    finished = update.finished
  }
}
