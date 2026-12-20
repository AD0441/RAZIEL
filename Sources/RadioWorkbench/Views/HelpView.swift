import SwiftUI

struct HelpView: View {
    @Bindable var center: HelpCenter
    @Bindable var preferences: AppPreferencesStore
    @ViewState private var book: HelpBook?
    @ViewState private var error = false
    @ViewState private var search = ""
    @ViewState private var section: HelpSection?
    @FocusState private var searchFocused: Bool

    private var results: [HelpArticle] { book?.matching(search, section: section) ?? [] }
    var body: some View {
        let entries = results
        VStack(spacing: 0) {
            navigationControls
            Divider()
        NavigationSplitView {
            VStack(spacing: 10) {
                TextField("Buscar en la ayuda", text: $search)
                    .textFieldStyle(.roundedBorder).focused($searchFocused)
                    .accessibilityIdentifier("help-search")
                Picker("Sección", selection: $section) {
                    Text("Todas las secciones").tag(HelpSection?.none)
                    ForEach(HelpSection.allCases) { item in
                        Text(AppLocalization.text(item.title, language: preferences.values.language)).tag(Optional(item))
                    }
                }
                List(selection: Binding<String?>(get: { center.selectedID }, set: { if let id = $0 { center.show(id) } })) {
                    ForEach(HelpSection.allCases) { category in
                        let articles = entries.filter { $0.section == category }
                        if !articles.isEmpty {
                            Section(LocalizedStringKey(category.title)) {
                                ForEach(articles) { article in
                                    Text(verbatim: article.title).tag(article.id)
                                }
                            }
                        }
                    }
                }.listStyle(.sidebar)
                if entries.isEmpty { Text("Sin coincidencias. Prueba con una palabra o borra el filtro.").font(.caption).foregroundStyle(.secondary).padding(8) }
            }.padding([.horizontal, .top], 10)
                .navigationSplitViewColumnWidth(min: 235, ideal: 290, max: 370)
        } detail: {
            if let book, let article = book.article(center.selectedID) {
                ScrollView {
                    HelpArticleView(article: article, book: book, onSelect: { center.show($0) })
                        .frame(maxWidth: 760, alignment: .leading).padding(28)
                        .frame(maxWidth: .infinity, alignment: .topLeading)
                }.id(book.language + ":" + article.id)
            } else if error {
                ContentUnavailableView("No se pudo abrir la ayuda", systemImage: "book.closed",
                    description: Text("Faltan recursos de ayuda o están incompletos. Reinstala la app desde el ZIP oficial; tu biblioteca se conserva."))
            } else { ProgressView("Abriendo ayuda…") }
        }
        .navigationTitle(AppLocalization.text("Ayuda de RAZIEL", language: preferences.values.language))
        }
        .onChange(of: center.contextRequest) { search = ""; section = nil }
        .task(id: preferences.values.language) {
            do {
                book = try center.book(language: preferences.values.language); error = false
                if book?.article(center.selectedID) == nil { center.show(.start) }
            } catch { book = nil; self.error = true }
        }
    }
    private var navigationControls: some View {
        HStack {
            Button { center.goBack() } label: { Label("Atrás", systemImage: "chevron.left") }.disabled(!center.canGoBack)
            Button { center.goForward() } label: { Label("Adelante", systemImage: "chevron.right") }.disabled(!center.canGoForward)
            Button { search = ""; section = nil; center.show(.start) } label: { Label("Primeros pasos", systemImage: "house") }
            Spacer()
            Button { searchFocused = true } label: { Label("Buscar en la ayuda", systemImage: "magnifyingglass") }.keyboardShortcut("f")
        }.buttonStyle(.borderless).padding(.horizontal, 14).padding(.vertical, 9)
    }
}

struct HelpArticleView: View {
    let article: HelpArticle
    let book: HelpBook
    let onSelect: (String) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            Text(verbatim: article.title).font(.largeTitle.weight(.semibold)).accessibilityAddTraits(.isHeader)
            prose(article.summary).font(.title3).foregroundStyle(.secondary)
            if !article.start.isEmpty { block("Punto de partida", text: article.start) }
            if !article.requirements.isEmpty {
                VStack(alignment: .leading, spacing: 8) {
                    heading("Necesitas")
                    ForEach(Array(article.requirements.enumerated()), id: \.offset) { _, text in
                        HStack(alignment: .top) { Text("•"); prose(text) }
                    }
                }
            }
            if !article.steps.isEmpty {
                VStack(alignment: .leading, spacing: 12) {
                    heading("Pasos")
                    ForEach(Array(article.steps.enumerated()), id: \.offset) { index, text in
                        HStack(alignment: .top, spacing: 12) {
                            Text("\(index + 1).").monospacedDigit()
                                .frame(minWidth: 24, alignment: .trailing).foregroundStyle(.secondary)
                            prose(text).frame(maxWidth: .infinity, alignment: .leading)
                        }
                    }
                }
            }
            ForEach(Array(article.paragraphs.enumerated()), id: \.offset) { _, text in prose(text) }
            if !article.result.isEmpty {
                GroupBox { block("Resultado esperado", text: article.result).frame(maxWidth: .infinity, alignment: .leading).padding(6) }
            }
            if !article.location.isEmpty { block("Dónde queda guardado", text: article.location) }
            let related = article.related.compactMap(book.article)
            if !related.isEmpty {
                Divider(); heading("Ver también")
                ForEach(related) { item in
                    Button { onSelect(item.id) } label: { Label(item.title, systemImage: item.section == .glossary ? "text.book.closed" : "arrow.right.circle") }
                        .buttonStyle(.link)
                }
            }
        }.textSelection(.enabled)
    }
    private func prose(_ text: String) -> Text {
        let value = HelpLabels.resolve(text, language: book.language)
        return Text((try? AttributedString(markdown: value, options: .init(interpretedSyntax: .inlineOnlyPreservingWhitespace))) ?? AttributedString(value))
    }
    private func heading(_ text: String) -> some View {
        Text(AppLocalization.text(text, language: book.language)).font(.headline).accessibilityAddTraits(.isHeader)
    }
    private func block(_ title: String, text: String) -> some View {
        VStack(alignment: .leading, spacing: 7) { heading(title); prose(text) }
    }
}
