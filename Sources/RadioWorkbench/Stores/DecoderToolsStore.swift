import AppKit
import Observation
import RadioCore

@MainActor @Observable final class DecoderToolsStore {
  var tool: DecoderTool = .rs41
  var inputURL: URL?
  var executableURL: URL?
  var format: IQSampleFormat = .cu8
  var sampleRate = 48000.0
  var centerHz = 403000000.0
  var channelHz = 403000000.0
  var inverted = false
  var audioChannel = 0
  var busy = false
  var log = ""
  var status = "Selecciona un motor y una grabación."
  var events: [ReceptionEvent] = []
  var error: String?
  var result: DecoderToolResult?
  var directory: URL?
  @ObservationIgnored private var task: Task<Void, Never>?
  var installed: URL? { executableURL ?? tool.installedURL() }
  func toolChanged() {
    executableURL = nil
    result = nil
    events = []
    error = nil
    switch tool {
    case .ais:
      sampleRate = 288000
      centerHz = 162_000_000
    case .sensors:
      sampleRate = 250000
      centerHz = 433_920_000
    case .vdl2:
      sampleRate = 2_520_000
      centerHz = 136_975_000
    case .hfdl:
      sampleRate = 192000
      centerHz = 11_384_000
    case .adsb:
      sampleRate = 2_400_000
      centerHz = 1_090_000_000
    default:
      sampleRate = 48000
      centerHz = 403_000_000
    }
    channelHz = centerHz
  }
  func chooseInput() {
    let panel = NSOpenPanel()
    panel.allowsMultipleSelection = false
    guard panel.runModal() == .OK, let url = panel.url else { return }
    if url.pathExtension == "sigmf-meta" {
      do {
        let recording = try SigMF.inspect(metadataURL: url)
        guard let format = recording.satDumpFormat, let capture = recording.captures.first,
          let frequency = capture.frequencyHz
        else { throw DecoderToolError.invalidInput }
        self.format = format
        sampleRate = recording.sampleRate
        centerHz = frequency
        channelHz = frequency
        inputURL = recording.datasetURL
        status = "Metadatos SigMF importados. Confirma el canal de la señal antes de iniciar."
      } catch { self.error = error.localizedDescription }
    } else {
      inputURL = url
    }
  }
  func chooseExecutable() {
    let panel = NSOpenPanel()
    panel.allowsMultipleSelection = false
    panel.canChooseDirectories = false
    guard panel.runModal() == .OK, let url = panel.url else { return }
    executableURL = url.pathExtension == "app" ? Bundle(url: url)?.executableURL : url
  }
  func start(events store: ReceptionEventStore) {
    guard !busy, let file = inputURL, let executable = installed else {
      error = DecoderToolError.unavailable.localizedDescription
      return
    }
    let input = DecoderToolInput(
      tool: tool, file: file, format: format, sampleRate: sampleRate, centerHz: centerHz,
      channelHz: channelHz, audioChannel: .channel(audioChannel), inverted: inverted)
    let root = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
      .appendingPathComponent("RadioWorkbench/DecoderJobs")
    let directory = root.appendingPathComponent(UUID().uuidString)
    self.directory = directory
    busy = true
    error = nil
    result = nil
    log = ""
    events = []
    status = "Procesando archivo; recepción offline."
    task = Task { [self, store] in
      defer {
        busy = false
        task = nil
      }
      do {
        let result = try await DecoderToolJob.run(
          input: input, executable: executable, directory: directory
        ) { [weak self, weak store] progress in
          await MainActor.run {
            self?.log = progress.log
            self?.events = progress.events
            for event in progress.events { store?.ingest(event) }
          }
        }
        self.result = result
        status =
          result.exitCode == 0
          ? "Trabajo terminado. Revisa los mensajes y productos; código 0 no garantiza una recepción."
          : "El motor terminó con código \(result.exitCode). Revisa el registro."
        if result.progress.discardedLines > 0 {
          status += " JSON rechazados: \(result.progress.discardedLines)."
        }
      } catch is CancellationError {
        status = "Trabajo cancelado; los archivos parciales permanecen en la carpeta del trabajo."
      } catch {
        self.error = error.localizedDescription
        status = "No se completó el trabajo."
      }
    }
  }
  func cancel() { task?.cancel() }
  func showProducts() {
    if let directory { NSWorkspace.shared.activateFileViewerSelecting([directory]) }
  }
  func openVoice() {
    if let url = result?.voiceURL { NSWorkspace.shared.activateFileViewerSelecting([url]) }
  }
}
