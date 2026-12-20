import AppKit
import Foundation
import SwiftUI
import Testing
import Vision
@testable import RadioCore
@testable import RadioWorkbench

@Suite(.serialized) @MainActor struct HelpCenterTests {
    private func book(_ language: String) throws -> HelpBook {
        try HelpBook.load(language: language, bundle: AppLocalization.resourceBundle)
    }

    @Test func helpBooksHaveEquivalentTasksAndValidInternalLinks() throws {
        let es = try book("es"), en = try book("en")
        #expect(es.articles.map(\.id) == en.articles.map(\.id))
        for source in es.articles {
            let translated = try #require(en.article(source.id))
            #expect(source.section == translated.section)
            #expect(source.steps.count == translated.steps.count)
            #expect(source.requirements.count == translated.requirements.count)
            #expect(source.paragraphs.count == translated.paragraphs.count)
            #expect(source.related == translated.related)
            #expect(source.start.isEmpty == translated.start.isEmpty)
            #expect(source.result.isEmpty == translated.result.isEmpty)
            #expect(source.location.isEmpty == translated.location.isEmpty)
            #expect(Set(source.allText.flatMap(HelpLabels.keys)) == Set(translated.allText.flatMap(HelpLabels.keys)))
        }
        #expect(es.articles.filter { $0.section == .glossary }.count >= 35)
        #expect(es.articles.filter { $0.section == .problems }.count >= 8)
        for task in es.articles where task.section == .tasks || task.id == "start" {
            #expect(!task.start.isEmpty && !task.steps.isEmpty && !task.result.isEmpty)
        }
    }

    @Test func helpControlLabelsUseTheNativeEnglishCatalog() throws {
        let en = try book("en")
        let url = try #require(AppLocalization.resourceBundle.url(forResource: "Localizable", withExtension: "strings", subdirectory: "en.lproj"))
        let native = try #require(try PropertyListSerialization.propertyList(from: Data(contentsOf: url), options: [], format: nil) as? [String:String])
        let keys = Set(en.articles.flatMap(\.allText).flatMap(HelpLabels.keys))
        #expect(!keys.isEmpty)
        for key in keys {
            let literalControls = Set(RadioMode.allCases.map(\.title) + ["Audio (Hz)", "Invertir espectro IF"])
            guard let visible = native[key] else {
                #expect(literalControls.contains(key), "Help references an unknown control: \(key)")
                #expect(AppLocalization.text(key, language: "en") == key)
                continue
            }
            #expect(AppLocalization.text(key, language: "en") == visible)
            #expect(!HelpLabels.resolve("{{" + key + "}}", language: "en").contains("{{"))
        }
    }

    @Test func helpSearchFindsSymptomsTermsAndTranslatedControls() throws {
        #expect(try book("es").matching("saturacion").contains { $0.section == .problems })
        #expect(try book("en").matching("clipping").contains { $0.section == .problems })
        for language in ["es", "en"] {
            let content = try book(language)
            for term in ["WPM", "dBFS", "AGL", "I/Q", "UTC", "CRC"] {
                #expect(content.matching(term, section: .glossary).contains { $0.section == .glossary })
            }
            let open = AppLocalization.text("Abrir audio", language: language)
            #expect(!content.matching(open).isEmpty)
            #expect(content.matching("xyz-no-such-help-entry-8371").isEmpty)
            #expect(content.matching("AGL xyz-no-such-help-entry-8371").isEmpty)
        }
    }

    @Test func helpNavigationKeepsTheTopicWhenLanguageChanges() throws {
        let center = HelpCenter()
        center.open(.terrain)
        let request = center.contextRequest
        #expect(try center.book(language: "es").article(center.selectedID)?.id == "terrain")
        #expect(try center.book(language: "en").article(center.selectedID)?.id == "terrain")
        center.show(.glossary); center.goBack()
        #expect(center.selectedID == "terrain" && center.canGoForward)
        center.goForward(); #expect(center.selectedID == "glossary")
        center.open(.terrain)
        #expect(center.contextRequest != request)
        center.goBack(); center.show(.audio)
        #expect(!center.canGoForward)
    }

    @Test func helpRejectsBrokenLinksAndDuplicateArticles() throws {
        let content = try book("es")
        let first = try #require(content.articles.first)
        let duplicate = HelpBook(language: "es", articles: content.articles + [first])
        #expect(throws: HelpBookError.self) { try duplicate.validate(expectedLanguage: "es") }
        let bad = HelpArticle(id: first.id, section: first.section, title: first.title, summary: first.summary,
            start: first.start, requirements: first.requirements, steps: first.steps, result: first.result,
            location: first.location, paragraphs: first.paragraphs, related: ["missing-article"])
        let broken = HelpBook(language: "es", articles: [bad] + content.articles.dropFirst())
        #expect(throws: HelpBookError.self) { try broken.validate(expectedLanguage: "es") }
    }

    @Test func helpFirstCWTaskSavesAndReopensAnIsolatedReception() async throws {
        let root = FileManager.default.temporaryDirectory.appendingPathComponent("raziel-help-flow-" + UUID().uuidString)
        let suite = "RAZIEL.help.tests." + UUID().uuidString
        let defaults = try #require(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite); try? FileManager.default.removeItem(at: root) }
        let preferences = AppPreferencesStore(defaults: defaults)
        preferences.values.libraryPath = root.path; preferences.values.restoreSession = false
        let receiver = ReceiverStore(preferences: preferences, inputProfileURL: root.appendingPathComponent("input-profiles.json"))
        defer { receiver.stop() }
        let source = try #require(Bundle.module.url(forResource: "morse_8000_mono_clean", withExtension: "wav", subdirectory: "Fixtures"))
        for language in ["es", "en"] {
            preferences.values.language = language
            let guide = try book(language)
            #expect(guide.article("start")?.steps.isEmpty == false)
            receiver.select(.morse); receiver.settings.cwEngine = .manual
            receiver.settings.frequency = 700; receiver.settings.wordsPerMinute = 20
            receiver.settings.audioChannel = .mix
            receiver.decode(source)
            try await waitUntil { !receiver.busy }
            #expect(receiver.error == nil)
            #expect(receiver.text.trimmingCharacters(in: .whitespacesAndNewlines) == "CQ TEST 123")
            receiver.destination = .library
            receiver.receptionLibrary.importAudio(from: source, title: "CW demonstration " + language,
                mode: receiver.mode, settings: receiver.settings,
                rf: .init(modulation: .usb, bandwidthHz: 600), capturedAt: nil)
            try await waitUntil { !receiver.receptionLibrary.busy }
            #expect(receiver.receptionLibrary.error == nil)
            let saved = try #require(receiver.receptionLibrary.selectedSession)
            #expect(saved.settings == receiver.settings && saved.capturedAt == nil)
            receiver.text = ""
            receiver.receptionLibrary.openSelected { item, url in receiver.openReception(item, url: url) }
            try await waitUntil { !receiver.receptionLibrary.busy }
            try await waitUntil { !receiver.busy }
            #expect(receiver.error == nil)
            #expect(receiver.text.trimmingCharacters(in: .whitespacesAndNewlines) == "CQ TEST 123")
            #expect(try Data(contentsOf: try #require(receiver.lastURL)) == Data(contentsOf: source))
        }
    }

    @Test(.enabled(if: ProcessInfo.processInfo.environment["RAZIEL_HELP_VALIDATION_DIR"] != nil))
    func helpViewChangesItsRenderedLanguageWithPreferences() async throws {
        let suite = "RAZIEL.help.render." + UUID().uuidString
        let defaults = try #require(UserDefaults(suiteName: suite))
        let preferences = AppPreferencesStore(defaults: defaults), center = HelpCenter()
        let view = NSHostingView(rootView: HelpTestRoot(center: center, preferences: preferences))
        let window = NSWindow(contentRect: NSRect(x: 0, y: 0, width: 1060, height: 760),
            styleMask: [.titled, .closable], backing: .buffered, defer: false)
        window.isReleasedWhenClosed = false; window.contentView = view
        window.orderFront(nil)
        defer { window.orderOut(nil); window.close(); defaults.removePersistentDomain(forName: suite) }
        for language in ["es", "en"] {
            preferences.values.language = language
            let expected = try #require(book(language).article("start")).summary
            let prefix = normalized(String(expected.prefix(22)))
            let deadline = ProcessInfo.processInfo.systemUptime + 15
            var visible = "", image: NSBitmapImageRep?
            repeat {
                try await Task.sleep(for: .milliseconds(120))
                view.layoutSubtreeIfNeeded()
                if let rep = view.bitmapImageRepForCachingDisplay(in: view.bounds) {
                    view.cacheDisplay(in: view.bounds, to: rep); image = rep
                    if let cg = rep.cgImage {
                        let request = VNRecognizeTextRequest()
                        request.recognitionLevel = .accurate
                        request.recognitionLanguages = ["es-ES", "en-US"]
                        try VNImageRequestHandler(cgImage: cg, options: [:]).perform([request])
                        visible = request.results?.compactMap { $0.topCandidates(1).first?.string }.joined(separator: " ") ?? ""
                    }
                }
            } while !normalized(visible).contains(prefix) && ProcessInfo.processInfo.systemUptime < deadline
            #expect(normalized(visible).contains(prefix), "Rendered help did not switch to \(language): \(visible)")
            if let output = ProcessInfo.processInfo.environment["RAZIEL_HELP_VALIDATION_DIR"], let image {
                let directory = URL(fileURLWithPath: output)
                try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
                let png = try #require(image.representation(using: .png, properties: [:]))
                try png.write(to: directory.appendingPathComponent("help-" + language + ".png"))
            }
        }
    }
    private func normalized(_ value: String) -> String {
        value.folding(options: [.caseInsensitive, .diacriticInsensitive], locale: Locale(identifier: "en"))
            .components(separatedBy: .whitespacesAndNewlines).joined()
    }

    private func waitUntil(_ condition: () -> Bool) async throws {
        let deadline = ProcessInfo.processInfo.systemUptime + 15
        while !condition(), ProcessInfo.processInfo.systemUptime < deadline { try await Task.sleep(for: .milliseconds(30)) }
        try #require(condition(), "Help walkthrough operation did not finish within 15 seconds")
    }
}

private struct HelpTestRoot: View {
    let center: HelpCenter
    @Bindable var preferences: AppPreferencesStore
    var body: some View {
        HelpView(center: center, preferences: preferences)
            .environment(\.locale, Locale(identifier: preferences.values.language))
            // cacheDisplay omits the window-server material behind a transparent hosting view.
            .background(Color(nsColor: .windowBackgroundColor))
            .frame(width: 1060, height: 760)
    }
}
