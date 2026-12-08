import Foundation

/// Wann Krypta um eine Bewertung bittet.
///
/// Nur über die Systemabfrage von StoreKit (`requestReview`), nie mit einer
/// Gegenleistung und nie mit einem eigenen Dialog (Guideline 5.6.1). Gefragt
/// wird an guten Momenten und nur im entsperrten Messenger, nie über dem
/// Rechner, denn die Abfrage nennt den Namen der App: nach mindestens 20
/// gesendeten Nachrichten an drei verschiedenen Tagen oder nachdem ein Kontakt
/// verifiziert wurde. Höchstens einmal je App-Version; iOS selbst zeigt die
/// Abfrage ohnehin höchstens dreimal in 365 Tagen.
///
/// Der Zähler liegt im Schlüsselbund dieses Geräts, verlässt es nie und
/// verschwindet mit „Alles löschen“.
@MainActor
enum ReviewPrompt {
    static let minimumMessages = 20
    static let minimumDays = 3

    private struct State: Codable {
        var sent = 0
        var days: [String] = []
        var verified = false
        var askedVersion: String?
    }

    static func noteMessageSent(at date: Date = .now) {
        update { state in
            state.sent += 1
            let day = dayString(date)
            if !state.days.contains(day) {
                state.days.append(day)
                if state.days.count > minimumDays { state.days.removeFirst(state.days.count - minimumDays) }
            }
        }
    }

    static func noteVerified() {
        update { $0.verified = true }
    }

    /// Ob jetzt ein guter Moment wäre. Die Sperre (Rechner, Face ID,
    /// Tresor-Passwort) prüft die aufrufende Ansicht.
    static var isDue: Bool {
        #if DEBUG
        if DemoMode.isActive { return false }
        #endif
        let state = load()
        guard state.askedVersion != appVersion else { return false }
        return state.verified || (state.sent >= minimumMessages && state.days.count >= minimumDays)
    }

    static func markAsked() {
        update { state in
            state = State()
            state.askedVersion = appVersion
        }
    }

    // MARK: - Speicher

    private static var appVersion: String {
        Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "?"
    }

    private static func dayString(_ date: Date) -> String {
        let parts = Calendar(identifier: .gregorian).dateComponents([.year, .month, .day], from: date)
        return String(format: "%04d-%02d-%02d", parts.year ?? 0, parts.month ?? 0, parts.day ?? 0)
    }

    private static func load() -> State {
        guard let data = Keychain.data(.reviewState), let state = try? JSONDecoder().decode(State.self, from: data) else { return State() }
        return state
    }

    private static func update(_ change: (inout State) -> Void) {
        var state = load()
        change(&state)
        if let data = try? JSONEncoder().encode(state) { Keychain.set(data, for: .reviewState) }
    }
}
