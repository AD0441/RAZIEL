import SwiftUI

/// Navigation belongs to the help window, never to a reception session.
@Observable @MainActor final class HelpCenter {
    static let windowID = "raziel-help"
    private(set) var selectedID = HelpTopic.start.rawValue
    private(set) var contextRequest = UUID()
    private var history = [HelpTopic.start.rawValue]
    private var historyIndex = 0
    private var books: [String: HelpBook] = [:]

    var canGoBack: Bool { historyIndex > 0 }
    var canGoForward: Bool { historyIndex + 1 < history.count }

    func open(_ topic: HelpTopic) { show(topic); contextRequest = UUID() }
    func show(_ topic: HelpTopic) { show(topic.rawValue) }
    func show(_ id: String) {
        guard id != selectedID else { return }
        history = Array(history.prefix(historyIndex + 1))
        history.append(id)
        if history.count > 64 { history.removeFirst(history.count - 64) }
        historyIndex = history.count - 1
        selectedID = id
    }
    func goBack() {
        guard canGoBack else { return }
        historyIndex -= 1; selectedID = history[historyIndex]
    }
    func goForward() {
        guard canGoForward else { return }
        historyIndex += 1; selectedID = history[historyIndex]
    }
    func book(language: String) throws -> HelpBook {
        let key = language == "en" ? "en" : "es"
        if let cached = books[key] { return cached }
        let book = try HelpBook.load(language: key, bundle: AppLocalization.resourceBundle)
        books[key] = book
        return book
    }
}
