import AppKit
import SwiftUI

/// One application-wide help panel preserves navigation. AppKit owns only the
/// panel lifetime; HelpCenter and SwiftUI own its content.
@MainActor final class HelpPresenter {
    static let shared = HelpPresenter()
    private let center = HelpCenter()
    private var controller: NSWindowController?
    func show(_ topic: HelpTopic) {
        center.open(topic)
        if controller == nil {
            // NSPanel does not keep radio reception alive after the last main
            // window closes; it still accepts typing and stays visible with SDR++.
            let panel = NSPanel(contentRect: NSRect(x: 0, y: 0, width: 1060, height: 760),
                styleMask: [.titled, .closable, .resizable], backing: .buffered, defer: false)
            panel.isReleasedWhenClosed = false; panel.hidesOnDeactivate = false
            panel.isFloatingPanel = false; panel.becomesKeyOnlyIfNeeded = false
            panel.minSize = NSSize(width: 800, height: 560)
            panel.identifier = NSUserInterfaceItemIdentifier(HelpCenter.windowID)
            panel.setFrameAutosaveName("RAZIELHelp")
            panel.contentView = NSHostingView(rootView: HelpWindowRoot(center: center, preferences: .shared))
            if !panel.setFrameUsingName("RAZIELHelp") { panel.center() }
            controller = NSWindowController(window: panel)
        }
        updateWindowProperties()
        controller?.showWindow(nil); controller?.window?.makeKeyAndOrderFront(nil)
        NSApp.activate(ignoringOtherApps: true)
    }
    func updateWindowProperties() {
        controller?.window?.title = AppLocalization.text("Ayuda de RAZIEL")
        switch AppPreferencesStore.shared.values.appearance {
        case "dark": controller?.window?.appearance = NSAppearance(named: .darkAqua)
        case "light": controller?.window?.appearance = NSAppearance(named: .aqua)
        default: controller?.window?.appearance = nil
        }
    }
}

private struct HelpWindowRoot: View {
    let center: HelpCenter
    @Bindable var preferences: AppPreferencesStore
    var body: some View {
        HelpView(center: center, preferences: preferences)
            .environment(\.locale, Locale(identifier: preferences.values.language))
            .tint(preferences.colorPalette.color)
            .preferredColorScheme(preferences.values.appearance == "system" ? nil : preferences.values.appearance == "dark" ? .dark : .light)
            .font(.system(size: CGFloat(preferences.values.textSize)))
            .onChange(of: preferences.values.language) { HelpPresenter.shared.updateWindowProperties() }
            .onChange(of: preferences.values.appearance) { HelpPresenter.shared.updateWindowProperties() }
    }
}
