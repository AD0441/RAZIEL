import Foundation

/// Both languages share stable article IDs. Interface labels are resolved from
/// the same reviewed translation table as controls, rather than translated twice.
struct HelpBook: Decodable, Sendable {
    let language: String
    let articles: [HelpArticle]

    static func load(language: String, bundle: Bundle) throws -> HelpBook {
        let language = language == "en" ? "en" : "es"
        guard let url = bundle.url(forResource: language, withExtension: "json", subdirectory: "Help") else {
            throw HelpBookError.missingResource
        }
        let book = try JSONDecoder().decode(HelpBook.self, from: Data(contentsOf: url))
        try book.validate(expectedLanguage: language)
        return book
    }

    func validate(expectedLanguage: String) throws {
        let ids = Set(articles.map(\.id))
        guard language == expectedLanguage, ids.count == articles.count,
              Set(HelpTopic.allCases.map(\.rawValue)).isSubset(of: ids),
              Set(HelpSection.allCases).isSubset(of: Set(articles.map(\.section))),
              articles.allSatisfy({ !$0.title.isEmpty && !$0.summary.isEmpty && !$0.id.isEmpty
                  && Set($0.related).isSubset(of: ids) }) else { throw HelpBookError.invalidResource }
    }

    func article(_ id: String) -> HelpArticle? { articles.first { $0.id == id } }

    @MainActor func matching(_ query: String, section: HelpSection? = nil) -> [HelpArticle] {
        let words = query.folding(options: [.caseInsensitive, .diacriticInsensitive], locale: Locale(identifier: language))
            .split(whereSeparator: \.isWhitespace).map(String.init)
        return articles.filter { article in
            guard section == nil || article.section == section else { return false }
            guard !words.isEmpty else { return true }
            let content = article.allText.map { HelpLabels.resolve($0, language: language) }.joined(separator: " ")
                .folding(options: [.caseInsensitive, .diacriticInsensitive], locale: Locale(identifier: language))
            return words.allSatisfy(content.contains)
        }
    }
}

struct HelpArticle: Decodable, Identifiable, Sendable {
    let id: String
    let section: HelpSection
    let title: String
    let summary: String
    let start: String
    let requirements: [String]
    let steps: [String]
    let result: String
    let location: String
    let paragraphs: [String]
    let related: [String]

    var allText: [String] { [title, summary, start, result, location] + requirements + steps + paragraphs }
}

enum HelpSection: String, Decodable, CaseIterable, Identifiable, Sendable {
    case start, tasks, glossary, problems, data
    var id: String { rawValue }
    var title: String {
        switch self {
        case .start: "Primeros pasos"
        case .tasks: "Cómo se usa"
        case .glossary: "Glosario"
        case .problems: "Problemas frecuentes"
        case .data: "Datos y requisitos"
        }
    }
}

enum HelpBookError: Error {
    case missingResource, invalidResource
}

@MainActor enum HelpLabels {
    private static let expression = try! NSRegularExpression(pattern: #"\{\{([^{}]+)\}\}"#)
    static func keys(in text: String) -> [String] {
        expression.matches(in: text, range: NSRange(text.startIndex..., in: text)).compactMap {
            Range($0.range(at: 1), in: text).map { String(text[$0]) }
        }
    }
    static func resolve(_ text: String, language: String) -> String {
        var result = text
        for match in expression.matches(in: text, range: NSRange(text.startIndex..., in: text)).reversed() {
            guard let whole = Range(match.range, in: text), let key = Range(match.range(at: 1), in: text) else { continue }
            let label = AppLocalization.text(String(text[key]), language: language)
            result.replaceSubrange(whole, with: "**" + label + "**")
        }
        return result
    }
}
