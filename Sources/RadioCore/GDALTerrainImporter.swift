import Darwin
import Foundation

public struct HGTCell: Hashable, Sendable {
  public let south: Int
  public let west: Int
  public var name: String { SRTMDirectory.filename(south: south, west: west) }
  public init(south: Int, west: Int) {
    self.south = south
    self.west = west
  }
}
public enum GDALTerrainImporter {
  public static var executable: URL? {
    ["/opt/homebrew/bin/gdalwarp", "/usr/local/bin/gdalwarp"].map { URL(fileURLWithPath: $0) }.first
    { FileManager.default.isExecutableFile(atPath: $0.path) }
  }
  public static func cells(origin: RadioLocation, radiusKm: Double) throws -> [HGTCell] {
    let layout = try TerrainCoverageLayout(origin: origin, radiusKm: radiusKm, side: 65)
    guard let nw = TerrainMercator.location(x: layout.minX, y: layout.minY),
      let se = TerrainMercator.location(x: layout.minX + layout.span, y: layout.minY + layout.span),
      nw.longitude <= se.longitude
    else { throw TerrainDEMError.unsupportedArea }
    var result: [HGTCell] = []
    for south in Int(floor(se.latitude))...Int(floor(nw.latitude)) {
      for west in Int(floor(nw.longitude))...Int(floor(se.longitude)) {
        result.append(HGTCell(south: south, west: west))
      }
    }
    guard result.count <= 16 else { throw TerrainDEMError.unsupportedArea }
    return result
  }
  public static func warpArguments(input: URL, cell: HGTCell, temporary: URL) -> [String] {
    let half = 0.5 / 3600
    func num(_ x: Double) -> String {
      String(format: "%.12f", locale: Locale(identifier: "en_US_POSIX"), x)
    }
    return [
      "-q", "-if", "GTiff", "-of", "GTiff", "-ot", "Int16", "-t_srs", "EPSG:4326",
      "-te", num(Double(cell.west) - half), num(Double(cell.south) - half),
      num(Double(cell.west + 1) + half), num(Double(cell.south + 1) + half),
      "-ts", "3601", "3601", "-r", "bilinear", "-dstnodata", "-32768", "-wm", "64", "-nomd",
      input.path, temporary.path,
    ]
  }
  /// Requires user-confirmed metres AMSL. Georeferencing is reprojected; a
  /// vertical datum conversion is not implied by changing the horizontal CRS.
  public static func run(
    input: URL, origin: RadioLocation, radiusKm: Double, directory: URL,
    warp: URL, progress: @escaping @Sendable (Int, Int) async -> Void
  ) async throws {
    let tiles = try cells(origin: origin, radiusKm: radiusKm)
    let translate = warp.deletingLastPathComponent().appendingPathComponent("gdal_translate")
    guard FileManager.default.isExecutableFile(atPath: translate.path), input.isFileURL,
      !FileManager.default.fileExists(atPath: directory.path)
    else { throw DecoderToolError.unavailable }
    let head = try FileHandle(forReadingFrom: input)
    defer { try? head.close() }
    let signature = try head.read(upToCount: 4) ?? Data()
    guard
      [
        Data([73, 73, 42, 0]), Data([77, 77, 0, 42]), Data([73, 73, 43, 0]), Data([77, 77, 0, 43]),
      ].contains(signature)
    else { throw DecoderToolError.invalidInput }
    try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
    for (index, cell) in tiles.enumerated() {
      try Task.checkCancellation()
      let temporary = directory.appendingPathComponent("staging.tif")
      let output = directory.appendingPathComponent(cell.name)
      defer { try? FileManager.default.removeItem(at: temporary) }
      try await command(
        warp, args: warpArguments(input: input, cell: cell, temporary: temporary),
        directory: directory)
      try await command(
        translate, args: ["-q", "-of", "SRTMHGT", "-b", "1", temporary.path, output.path],
        directory: directory)
      _ = try SRTMTile(data: Data(contentsOf: output, options: .mappedIfSafe))
      try? FileManager.default.removeItem(at: temporary)
      await progress(index + 1, tiles.count)
    }
    let manifest: [String: String] = [
      "source": input.path, "horizontalCRS": "EPSG:4326", "units": "metres AMSL (user-confirmed)",
      "resampling": "bilinear", "grid": "3601 nodes per degree", "nodata": "-32768",
    ]
    try JSONSerialization.data(withJSONObject: manifest, options: [.prettyPrinted, .sortedKeys])
      .write(to: directory.appendingPathComponent("source.json"), options: .atomic)
  }
  private final class Command: @unchecked Sendable {
    let process = Process(), pipe = Pipe(), lock = NSLock()
    var log = ""
    func consume(_ data: Data) {
      lock.withLock { log = String((log + String(decoding: data, as: UTF8.self)).suffix(8192)) }
    }
    var message: String { lock.withLock { log } }
    func cancel() {
      if process.isRunning {
        process.terminate()
        DispatchQueue.global().asyncAfter(deadline: .now() + 2) { [self] in
          if process.isRunning { kill(process.processIdentifier, SIGKILL) }
        }
      }
    }
  }
  private static func command(_ executable: URL, args: [String], directory: URL) async throws {
    let runner = Command()
    let process = runner.process
    guard let rawPath = realpath(directory.path, nil) else { throw DecoderToolError.invalidInput }
    let physicalPath = String(cString: rawPath)
    free(rawPath)
    let pathEncoder = JSONEncoder()
    pathEncoder.outputFormatting = [.withoutEscapingSlashes]
    let literal = String(
      decoding: try pathEncoder.encode(physicalPath), as: UTF8.self)
    process.executableURL = URL(fileURLWithPath: "/usr/bin/sandbox-exec")
    process.arguments =
      [
        "-p",
        "(version 1)(allow default)(deny network*)(deny file-write*)(allow file-write* (subpath \(literal)))",
        executable.path,
      ] + args
    process.currentDirectoryURL = directory
    process.standardInput = FileHandle.nullDevice
    process.standardOutput = runner.pipe
    process.standardError = runner.pipe
    runner.pipe.fileHandleForReading.readabilityHandler = { h in
      let data = h.availableData
      if data.isEmpty { h.readabilityHandler = nil } else { runner.consume(data) }
    }
    defer {
      runner.cancel()
      runner.pipe.fileHandleForReading.readabilityHandler = nil
    }
    try process.run()
    try await withTaskCancellationHandler {
      let deadline = ProcessInfo.processInfo.systemUptime + 600
      while process.isRunning {
        try Task.checkCancellation()
        guard ProcessInfo.processInfo.systemUptime < deadline else {
          throw DecoderToolError.timeout
        }
        try await Task.sleep(for: .milliseconds(100))
      }
      // isRunning is already false. waitUntilExit can wait on a different run loop
      // after an async executor hop, even though the owned child has exited.
      try Task.checkCancellation()
      guard process.terminationStatus == 0 else { throw DecoderToolError.failed(runner.message) }
    } onCancel: {
      runner.cancel()
    }
  }
}
