import RadioCore
import SwiftUI

@MainActor @Observable final class FldigiReceiveStore {
  var endpoint = "http://127.0.0.1:7362/RPC2"
  var mode: FldigiReceiveMode = .thor11
  var carrier = 1500
  var text = ""
  var status = ""
  var busy = false
  @ObservationIgnored private var task: Task<Void, Never>?
  func connect() {
    guard !busy else { return }
    guard let url = URL(string: endpoint) else {
      status = FldigiReceiverError.endpoint.localizedDescription
      return
    }
    busy = true
    status = "Conectando con fldigi…"
    text = ""
    task = Task { [self] in
      defer {
        busy = false
        task = nil
      }
      do {
        let client = try FldigiReceiver(endpoint: url)
        let version = try await client.call(.version)
        _ = try await client.call(.disableTX)
        let previous = try await client.call(.mode(mode))
        guard previous != "No such modem" else { throw FldigiReceiverError.response }
        _ = try await client.call(.carrier(carrier))
        // Discard pre-existing RX text; this session starts here.
        _ = try await client.call(.read)
        status = "fldigi \(version) · \(mode.rawValue) · recepción; TX deshabilitada en fldigi."
        while !Task.isCancelled {
          let received = try await client.call(.read)
          text = String((text + received).suffix(40000))
          try await Task.sleep(for: .milliseconds(300))
        }
      } catch is CancellationError { status = "Conexión de recepción detenida." } catch {
        status = error.localizedDescription
      }
    }
  }
  func stop() { task?.cancel() }
}
struct FldigiReceiverView: View {
  @ViewState private var store = FldigiReceiveStore()
  var body: some View {
    GroupBox("THOR · MFSK · DominoEX / fldigi") {
      VStack(alignment: .leading, spacing: 10) {
        Text(
          "El motor es fldigi externo. Configura allí el dispositivo de audio o reproduce su WAV; RAZIEL selecciona el modo y recoge el texto por XML-RPC local. USB, filtro RF inicial 3 kHz, centro 1500 Hz; conserva todo el ancho de la variante."
        ).font(.caption).foregroundStyle(.secondary)
        HStack {
          TextField("XML-RPC", text: $store.endpoint).frame(maxWidth: 320)
          Picker("Modo", selection: $store.mode) {
            ForEach(FldigiReceiveMode.allCases) { Text($0.rawValue).tag($0) }
          }.frame(width: 200)
          TextField("Centro Hz", value: $store.carrier, format: .number).frame(width: 90)
        }.textFieldStyle(.roundedBorder).disabled(store.busy)
        HStack {
          Button("Conectar en recepción") { store.connect() }.disabled(store.busy)
          Button("Desconectar") { store.stop() }.disabled(!store.busy)
          Link("fldigi", destination: URL(string: "https://github.com/w1hkj/fldigi")!)
        }
        Text(AppLocalization.text(store.status)).font(.caption).textSelection(.enabled)
        ScrollView {
          Text(store.text.isEmpty ? "—" : store.text).font(.system(.body, design: .monospaced))
            .textSelection(.enabled).frame(maxWidth: .infinity, alignment: .leading)
        }.frame(height: 120)
      }.padding(8)
    }.onDisappear { store.stop() }
  }
}
