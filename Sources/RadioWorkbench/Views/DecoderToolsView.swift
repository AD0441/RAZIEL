import RadioCore
import SwiftUI

struct DecoderToolsView: View {
  @Bindable var store: DecoderToolsStore
  let events: ReceptionEventStore
  let showMap: () -> Void
  var body: some View {
    ScrollView {
      VStack(alignment: .leading, spacing: 16) {
        Text("Motores y grabaciones").font(.largeTitle.weight(.semibold))
        Text(
          "Decodificación offline de audio, discriminador FM e I/Q con contratos de entrada explícitos."
        ).foregroundStyle(.secondary)
        Picker("Motor", selection: $store.tool) {
          ForEach(DecoderTool.allCases) { Text(AppLocalization.text($0.title)).tag($0) }
        }.frame(maxWidth: 500).disabled(store.busy).onChange(of: store.tool) { store.toolChanged() }
        Text(AppLocalization.text(store.tool.contract)).font(.callout).textSelection(.enabled)
        HStack {
          Label(
            store.installed?.lastPathComponent ?? AppLocalization.text("Motor no instalado"),
            systemImage: store.installed == nil ? "exclamationmark.circle" : "checkmark.circle")
          Button("Elegir ejecutable…") { store.chooseExecutable() }
          Link("Código fuente e instalación", destination: store.tool.sourceURL)
        }.font(.caption).disabled(store.busy)
        Text(store.installed?.path ?? "").font(.caption2).foregroundStyle(.secondary).textSelection(
          .enabled)
        HStack {
          Button(store.tool.usesIQ ? "Abrir I/Q o SigMF…" : "Abrir WAV…") { store.chooseInput() }
          Text(store.inputURL?.lastPathComponent ?? AppLocalization.text("Sin archivo")).lineLimit(
            2)
        }.disabled(store.busy)
        if store.tool.usesIQ {
          HStack {
            Picker("Formato I/Q", selection: $store.format) {
              ForEach(IQSampleFormat.allCases) { Text($0.rawValue).tag($0) }
            }.frame(width: 160)
            number("Tasa I/Q (S/s)", value: $store.sampleRate)
            number("Centro RF (Hz)", value: $store.centerHz)
            if [.vdl2, .hfdl, .adsb].contains(store.tool) {
              number("Canal RF (Hz)", value: $store.channelHz)
            }
          }.disabled(store.busy)
        } else {
          Picker("Canal WAV", selection: $store.audioChannel) {
            ForEach(0..<8, id: \.self) { Text("\($0+1)").tag($0) }
          }.frame(width: 180).disabled(store.busy)
        }
        if [.rs41, .m10, .m20, .dfm].contains(store.tool) {
          Toggle("Invertir discriminador", isOn: $store.inverted).disabled(store.busy)
        }
        if store.tool == .drm {
          Toggle("Invertir espectro IF", isOn: $store.inverted).disabled(store.busy)
        }
        HStack {
          Button("Iniciar trabajo") { store.start(events: events) }.buttonStyle(.borderedProminent)
            .disabled(store.busy || store.inputURL == nil || store.installed == nil)
          Button("Cancelar") { store.cancel() }.disabled(!store.busy)
          if store.directory != nil { Button("Ver productos") { store.showProducts() } }
          if store.result?.voiceURL != nil { Button("Mostrar voz WAV") { store.openVoice() } }
          Button("Ver mapa") { showMap() }.disabled(events.events.isEmpty)
        }
        if store.busy { ProgressView().controlSize(.small) }
        Text(AppLocalization.text(store.status)).font(.caption).textSelection(.enabled)
        if let error = store.error {
          Label(AppLocalization.text(error), systemImage: "exclamationmark.triangle")
            .foregroundStyle(.red).textSelection(.enabled)
        }
        Text(
          "Últimos 500 eventos del trabajo; posiciones solo cuando las contiene el mensaje. Los archivos no prueban recepción RF actual ni alcance de la antena local."
        ).font(.caption).foregroundStyle(.secondary)
        if !store.events.isEmpty {
          Table(store.events) {
            TableColumn("Protocolo", value: \.protocolName)
            TableColumn("Identidad", value: \.entityID)
            TableColumn("Mensaje", value: \.message)
          }.frame(height: 220)
        }
        GroupBox("Registro del motor") {
          ScrollView {
            Text(store.log.isEmpty ? "—" : store.log).font(.system(.caption, design: .monospaced))
              .textSelection(.enabled).frame(maxWidth: .infinity, alignment: .leading)
          }.frame(height: 220)
        }
        FldigiReceiverView()
      }.padding(24)
    }
  }
  private func number(_ title: String, value: Binding<Double>) -> some View {
    VStack(alignment: .leading) {
      Text(AppLocalization.text(title)).font(.caption)
      TextField(title, value: value, format: .number).textFieldStyle(.roundedBorder).frame(
        minWidth: 100, maxWidth: 170)
    }
  }
}
