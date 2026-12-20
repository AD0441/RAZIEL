import SwiftUI

struct HelpButton: View {
    let topic: HelpTopic
    var showsTitle = false
    var body: some View {
        Button { HelpPresenter.shared.show(topic) } label: {
            if showsTitle { Label("Ayuda de RAZIEL", systemImage: "book") }
            else { Label("Ayuda de esta sección", systemImage: "questionmark.circle").labelStyle(.iconOnly) }
        }.buttonStyle(.borderless)
            .help("Abrir instrucciones y glosario de esta sección.")
            .accessibilityIdentifier("context-help-" + topic.rawValue)
    }
}

struct HelpCommands: Commands {
    var body: some Commands {
        CommandGroup(replacing: .help) {
            Button(AppLocalization.text("Ayuda de RAZIEL")) { HelpPresenter.shared.show(.start) }.keyboardShortcut("?", modifiers: .command)
            Button(AppLocalization.text("Glosario")) { HelpPresenter.shared.show(.glossary) }
            Button(AppLocalization.text("Problemas frecuentes")) { HelpPresenter.shared.show(.problems) }
        }
    }
}
