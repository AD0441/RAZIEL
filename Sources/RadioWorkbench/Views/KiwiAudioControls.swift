import RadioCore
import SwiftUI

struct KiwiAudioControls: View {
  @Bindable var receiver: ReceiverStore
  var body: some View {
    VStack(alignment: .leading, spacing: 8) {
      TextField("URL KiwiSDR HTTP/HTTPS", text: $receiver.kiwiConfiguration.endpoint).textFieldStyle(
        .roundedBorder
      ).frame(maxWidth: 500)
      HStack {
        VStack(alignment: .leading, spacing: 4) {
          Text("Frecuencia kHz").font(.caption)
          TextField("kHz", value: $receiver.kiwiConfiguration.frequencyKHz, format: .number).frame(
            width: 140)
        }
        Picker("Demodulación", selection: $receiver.kiwiConfiguration.modulation) {
          ForEach(KiwiModulation.allCases) { Text($0.rawValue.uppercased()).tag($0) }
        }.frame(width: 160).onChange(of: receiver.kiwiConfiguration.modulation) {
          receiver.kiwiConfiguration.applyModulationPreset()
        }
        VStack(alignment: .leading, spacing: 4) {
          Text("Corte bajo Hz").font(.caption)
          TextField("Hz", value: $receiver.kiwiConfiguration.lowCut, format: .number).frame(
            width: 110)
        }
        VStack(alignment: .leading, spacing: 4) {
          Text("Corte alto Hz").font(.caption)
          TextField("Hz", value: $receiver.kiwiConfiguration.highCut, format: .number).frame(
            width: 110)
        }
      }.textFieldStyle(.roundedBorder)
      SecureField("Contraseña del receptor (opcional)", text: $receiver.kiwiConfiguration.password)
        .textFieldStyle(.roundedBorder).frame(maxWidth: 330)
      Text(
        "Usa la dirección del servicio KiwiSDR, sin ruta. Los receptores públicos admiten HTTP; para enviar una contraseña remota se exige HTTPS. Contraseña solo en memoria; no se guarda en perfiles. Pulsa Escuchar para conectar y Detener para liberar el canal remoto."
      ).font(.caption).foregroundStyle(.secondary)
      if !receiver.networkNotice.isEmpty {
        Text(AppLocalization.text(receiver.networkNotice)).font(.caption).foregroundStyle(.orange)
      }
    }.disabled(receiver.busy)
  }
}
