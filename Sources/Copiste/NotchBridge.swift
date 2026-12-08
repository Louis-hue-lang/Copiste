import AppKit
import Combine

/// Copiste dans AlyNotch (onglet « Extensions ») : pré-copies (colonne de gauche) et historique du presse-papier (colonne de droite).
/// Facultatif : sans AlyNotch, le client réessaie en silence toutes les 5 s et rien ne change pour Copiste.
final class NotchBridge {
    static let defaultsKey = "alynotchEnabled"
    static var isEnabled: Bool { UserDefaults.standard.object(forKey: defaultsKey) as? Bool ?? true }

    private let store: SnippetStore
    private let history: ClipboardHistory
    private let openSettings: () -> Void
    private var notch: AlyNotchExtension?
    private var storeChanges: AnyCancellable?
    private var refreshPending = false
    /// Textes de l'historique tels qu'affichés, pour retrouver celui qui est cliqué.
    private var shownHistory: [String] = []

    init(store: SnippetStore, history: ClipboardHistory, openSettings: @escaping () -> Void) {
        self.store = store
        self.history = history
        self.openSettings = openSettings
    }

    func setEnabled(_ enabled: Bool) {
        enabled ? start() : stop()
    }

    private func start() {
        guard notch == nil else { return }
        let notch = AlyNotchExtension(id: "fr.louisclauzier.copiste", name: "Copiste", symbol: "list.clipboard",
                                      repository: "Louis-hue-lang/Copiste")
        notch.onEvent = { [weak self] event in self?.handle(event) }
        self.notch = notch
        storeChanges = store.objectWillChange.sink { [weak self] _ in self?.scheduleRefresh() }
        history.onChange = { [weak self] in self?.scheduleRefresh() }
        refresh()
        notch.start()
    }

    private func stop() {
        guard let notch else { return }
        notch.stop()
        self.notch = nil
        storeChanges = nil
        history.onChange = nil
    }

    // MARK: - Panneau

    /// Regroupe les changements rapprochés (frappe dans l'éditeur, copies successives).
    private func scheduleRefresh() {
        guard !refreshPending else { return }
        refreshPending = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) { [weak self] in
            self?.refreshPending = false
            self?.refresh()
        }
    }

    /// Pré-copies affichées par dossier : chaque colonne défile seule, on peut en montrer davantage.
    private let snippetsPerFolder = 8
    /// Copies récentes affichées sous les épinglés.
    private let recentShown = 15

    private func refresh() {
        guard let notch else { return }
        typealias Item = AlyNotchExtension.Item
        typealias MenuEntry = AlyNotchExtension.Item.MenuEntry

        // Colonne de gauche : pré-copies.
        var snippetItems: [Item] = []
        let folders = store.folders.filter { !$0.snippets.isEmpty }
        if folders.isEmpty {
            snippetItems.append(.text(id: "snippets-empty", title: "Aucune pré-copie",
                                      subtitle: "Crée-les depuis « Gérer ».", symbol: "text.quote"))
        }
        // Un en-tête par dossier, puis ses pré-copies (le reste est signalé).
        for folder in folders {
            snippetItems.append(.text(id: "folder:\(folder.id.uuidString)",
                                      title: folder.name.isEmpty ? "Sans nom" : folder.name, symbol: "folder.fill"))
            for snippet in folder.snippets.prefix(snippetsPerFolder) {
                snippetItems.append(.row(id: "snippet:\(snippet.id.uuidString)",
                                         title: snippet.title.isEmpty ? SnippetMenu.label(snippet.content) : snippet.title,
                                         symbol: snippet.rtf == nil ? "text.quote" : "textformat"))
            }
            if folder.snippets.count > snippetsPerFolder {
                snippetItems.append(.text(id: "more:\(folder.id.uuidString)",
                                          subtitle: "+ \(folder.snippets.count - snippetsPerFolder) autres"))
            }
        }

        // Colonne de droite : historique du presse-papier, épinglés en tête.
        var historyItems: [Item] = []
        let pinned = history.pinned
        let recent = Array(history.recent.prefix(recentShown))
        shownHistory = pinned + recent
        if shownHistory.isEmpty {
            historyItems.append(.text(id: "history-empty", title: "Rien de copié pour l'instant",
                                      subtitle: "Ce que tu copies apparaîtra ici.", symbol: "clock"))
        }
        for (i, text) in shownHistory.enumerated() {
            let isPinned = i < pinned.count
            historyItems.append(.row(
                id: "history:\(i)",
                title: SnippetMenu.label(text),
                subtitle: !isPinned && i == pinned.count ? "Dernière copie" : nil,
                symbol: isPinned ? "pin.fill" : "clock",
                menu: [
                    isPinned ? MenuEntry(id: "unpin:\(i)", title: "Désépingler") : MenuEntry(id: "pin:\(i)", title: "Épingler"),
                    MenuEntry(id: "remove:\(i)", title: "Retirer de l'historique"),
                ]))
        }

        // « Gérer » et « Vider » sont dans l'en-tête des colonnes, toujours visibles (AlyNotch 0.11.0 ou plus).
        let manageButtons: [Item] = [.button(id: "manage", title: "Gérer les pré-copies", symbol: "folder.badge.gearshape")]
        let clearButtons: [Item] = recent.isEmpty
            ? []
            : [.button(id: "clear-history", title: "Vider l'historique (garde les épinglés)", symbol: "trash")]
        notch.setView(title: "Copiste", items: [
            .columns(id: "main", [
                .init(title: "Pré-copies", items: snippetItems, buttons: manageButtons),
                .init(title: "Historique", items: historyItems, buttons: clearButtons),
            ]),
        ])
    }

    // MARK: - Événements

    private func handle(_ event: AlyNotchExtension.Event) {
        switch (event.type, event.item) {
        case ("opened", _):
            refresh()
        case ("action", "manage"?):
            openSettings()
        case ("action", "clear-history"?):
            history.clear()
        case ("action", let item?) where item.hasPrefix("history:"):
            guard let text = shownText(item, prefix: "history:") else { return }
            copy(text: text, rtf: nil)
        case ("action", let item?) where item.hasPrefix("pin:"):
            if let text = shownText(item, prefix: "pin:") { history.pin(text) }
        case ("action", let item?) where item.hasPrefix("unpin:"):
            if let text = shownText(item, prefix: "unpin:") { history.unpin(text) }
        case ("action", let item?) where item.hasPrefix("remove:"):
            if let text = shownText(item, prefix: "remove:") { history.remove(text) }
        case ("action", let item?) where item.hasPrefix("snippet:"):
            guard let id = UUID(uuidString: String(item.dropFirst("snippet:".count))),
                  let snippet = store.folders.lazy.flatMap(\.snippets).first(where: { $0.id == id }) else { return }
            copy(text: snippet.content, rtf: snippet.rtf, title: snippet.title)
        default:
            break
        }
    }

    /// Texte de l'historique désigné par un identifiant « préfixe:index », tel qu'affiché.
    private func shownText(_ item: String, prefix: String) -> String? {
        guard let i = Int(item.dropFirst(prefix.count)), shownHistory.indices.contains(i) else { return nil }
        return shownHistory[i]
    }

    /// Copie sans coller : le clic a lieu dans le notch, l'app cible n'a pas forcément le focus.
    private func copy(text: String, rtf: Data?, title: String = "") {
        RichText.write(text: text, rtf: rtf)
        history.ignoreCurrent()
        notch?.showBanner(title: "Copié dans le presse-papier",
                          subtitle: title.isEmpty ? SnippetMenu.label(text) : title,
                          symbol: "checkmark.circle.fill", duration: 2)
    }
}
