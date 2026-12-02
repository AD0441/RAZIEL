import Foundation

public enum SRTMTerrainError: LocalizedError {
  case invalidTile(String)
  case tooManyTiles
  public var errorDescription: String? {
    switch self {
    case .invalidTile(let name):
      "SRTM HGT inválido: \(name). Se requieren 1201×1201 o 3601×3601 alturas Int16 big-endian en metros AMSL."
    case .tooManyTiles: "La carpeta supera el límite de 64 teselas HGT por trabajo."
    }
  }
}

/// HGT nodes include all four degree boundaries, north to south, big-endian.
/// Nodata (-32768) stays missing; never interpolated as a mountain or sea level.
public struct SRTMTile: Sendable {
  private let data: Data
  public let side: Int
  public init(data: Data) throws {
    switch data.count {
    case 1201 * 1201 * 2: side = 1201
    case 3601 * 3601 * 2: side = 3601
    default: throw SRTMTerrainError.invalidTile("tamaño")
    }
    self.data = data
  }
  public func elevation(latitude: Double, longitude: Double, south: Int, west: Int) -> Double? {
    let x = (longitude - Double(west)) * Double(side - 1)
    let y = (Double(south + 1) - latitude) * Double(side - 1)
    guard x.isFinite, y.isFinite, (0...Double(side - 1)).contains(x),
      (0...Double(side - 1)).contains(y)
    else { return nil }
    let col = min(side - 2, Int(floor(x)))
    let row = min(side - 2, Int(floor(y)))
    let fx = x - Double(col)
    let fy = y - Double(row)
    func node(_ row: Int, _ col: Int) -> Double? {
      let i = 2 * (row * side + col)
      let raw = Int16(bitPattern: UInt16(data[i]) << 8 | UInt16(data[i + 1]))
      return (-12000...12000).contains(Int(raw)) ? Double(raw) : nil
    }
    var value = 0.0
    for (r, c, w) in [
      (row, col, (1 - fx) * (1 - fy)), (row, col + 1, fx * (1 - fy)), (row + 1, col, (1 - fx) * fy),
      (row + 1, col + 1, fx * fy),
    ] where w > 1e-12 {
      guard let height = node(r, c) else { return nil }
      value += w * height
    }
    return value
  }
}

public struct SRTMDirectory {
  private let directory: URL
  private var tiles: [String: SRTMTile] = [:]
  private var missing: Set<String> = []
  private var loaded: Set<String> = []
  private var order: [String] = []
  private var previousCell: (south: Int, west: Int, name: String)?
  private var coarsestResolution = 30.0
  public init(directory: URL) { self.directory = directory }
  public static func filename(south: Int, west: Int) -> String {
    String(
      format: "%@%02d%@%03d.hgt", south < 0 ? "S" : "N", abs(south), west < 0 ? "W" : "E", abs(west)
    )
  }
  public mutating func elevation(at location: RadioLocation) throws -> Double? {
    let longitude = location.longitude == 180 ? -180 : location.longitude
    let south = Int(floor(location.latitude))
    let west = Int(floor(longitude))
    let name: String
    if let previousCell, previousCell.south == south, previousCell.west == west {
      name = previousCell.name
    } else {
      name = Self.filename(south: south, west: west)
      previousCell = (south, west, name)
    }
    if missing.contains(name) { return nil }
    if tiles[name] == nil {
      guard loaded.contains(name) || loaded.count < 64 else { throw SRTMTerrainError.tooManyTiles }
      let url = directory.appendingPathComponent(name)
      guard FileManager.default.fileExists(atPath: url.path) else {
        missing.insert(name)
        return nil
      }
      do {
        let tile = try SRTMTile(data: Data(contentsOf: url, options: .mappedIfSafe))
        if tile.side == 1201 { coarsestResolution = 93 }
        if order.count >= 8 { tiles.removeValue(forKey: order.removeFirst()) }
        loaded.insert(name)
        order.append(name)
        tiles[name] = tile
      } catch { throw SRTMTerrainError.invalidTile(name) }
    }
    return tiles[name]?.elevation(
      latitude: location.latitude, longitude: longitude, south: south, west: west)
  }
  public mutating func mosaic(keys: [TerrainTileKey], progress: @Sendable (Int, Int) async -> Void)
    async throws -> TerrainDEMMosaic
  {
    guard let zoom = keys.first?.zoom else { throw TerrainDEMError.invalidTile }
    var result: [TerrainTileKey: TerrainElevationTile] = [:]
    let pixels = Double((1 << zoom) * 256)
    for (offset, key) in keys.enumerated() {
      try Task.checkCancellation()
      var values = [Float](repeating: .nan, count: 65536)
      for row in 0..<256 {
        for col in 0..<256 {
          if let location = TerrainMercator.location(
            x: (Double(key.x * 256 + col) + 0.5) / pixels,
            y: (Double(key.y * 256 + row) + 0.5) / pixels),
            let h = try elevation(at: location)
          {
            values[row * 256 + col] = Float(h)
          }
        }
      }
      if values.contains(where: { $0.isFinite }) {
        result[key] = try TerrainElevationTile(key: key, elevations: values)
      }
      await progress(offset + 1, keys.count)
    }
    return TerrainDEMMosaic(
      zoom: zoom, tiles: result, missingTiles: keys.count - result.count,
      sourceLabel: "SRTM HGT · " + directory.lastPathComponent,
      minimumResolutionMeters: coarsestResolution)
  }
}
