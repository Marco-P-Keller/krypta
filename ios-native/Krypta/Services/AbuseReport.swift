import KryptaMessenger
import SwiftUI

/// Melden (App Review Guideline 1.2): Krypta kann keine Nachricht lesen,
/// deshalb geht eine Meldung als E-Mail an den Support. Sie enthält die
/// Kennung des Kontakts und, aus einer Nachricht heraus gemeldet, deren Text.
/// Beides steht sichtbar in der Mail und lässt sich vor dem Senden ändern.
/// Der Support kann das Konto auf dem Server sperren.
struct ReportTarget: Identifiable {
    let contactId: String
    let name: String
    /// Text der gemeldeten Nachricht, sonst `nil`.
    var messageText: String?

    var id: String { contactId + "|" + (messageText ?? "") }
}

enum AbuseReport {
    static let address = "support@connexa-gmbh.ch"

    static func mailURL(_ target: ReportTarget, reporter: String) -> URL? {
        var body = String(localized: "Beschreibe kurz, was passiert ist:") + "\n\n\n---\n"
        body += String(localized: "Gemeldete Kennung: \(target.contactId)") + "\n"
        body += String(localized: "Meine Kennung: \(reporter)") + "\n"
        if let text = target.messageText, !text.isEmpty {
            body += String(localized: "Gemeldete Nachricht:") + "\n" + String(text.prefix(1500)) + "\n"
        }
        var components = URLComponents()
        components.scheme = "mailto"
        components.path = address
        components.queryItems = [
            URLQueryItem(name: "subject", value: String(localized: "Krypta Chat: Meldung")),
            URLQueryItem(name: "body", value: body),
        ]
        return components.url
    }
}

extension View {
    /// Fragt nach, blockiert auf Wunsch und öffnet die Mail an den Support.
    func reportFlow(_ target: Binding<ReportTarget?>) -> some View {
        modifier(ReportFlow(target: target))
    }
}

private struct ReportFlow: ViewModifier {
    @Environment(MessengerEngine.self) private var engine
    @Environment(\.openURL) private var openURL
    @Binding var target: ReportTarget?
    /// Keine Mail-App: Adresse und Kennung zum Abschreiben zeigen.
    @State private var withoutMail: ReportTarget?

    func body(content: Content) -> some View {
        content
            .confirmationDialog(
                "\(target?.name ?? "") melden?",
                isPresented: Binding(get: { target != nil }, set: { if !$0 { target = nil } }),
                titleVisibility: .visible, presenting: target
            ) { t in
                Button("Melden und blockieren", role: .destructive) { send(t, block: true) }
                Button("Nur melden") { send(t, block: false) }
            } message: { t in
                if t.messageText == nil {
                    Text("Krypta kann deine Chats nicht lesen. Die Meldung geht per E-Mail an den Support, mit der Kennung dieses Kontakts. Wir prüfen jede Meldung und sperren Konten, die gegen die Regeln verstoßen.")
                } else {
                    Text("Krypta kann deine Chats nicht lesen. Die Meldung geht per E-Mail an den Support, mit der Kennung dieses Kontakts und dem Text dieser Nachricht. Wir prüfen jede Meldung und sperren Konten, die gegen die Regeln verstoßen.")
                }
            }
            .alert("Keine Mail-App gefunden", isPresented: Binding(get: { withoutMail != nil }, set: { if !$0 { withoutMail = nil } }), presenting: withoutMail) { _ in
                Button("Adresse kopieren") { SecurePasteboard.copy(AbuseReport.address) }
                Button("OK", role: .cancel) {}
            } message: { t in
                Text("Schreib an den Support und nenne die Kennung des Kontakts:") + Text(verbatim: "\n\(AbuseReport.address)\n\(t.contactId)")
            }
    }

    private func send(_ t: ReportTarget, block: Bool) {
        if block {
            Haptics.destructive()
            engine.block(t.contactId)
        }
        guard let url = AbuseReport.mailURL(t, reporter: engine.userId) else { return }
        openURL(url) { accepted in
            if !accepted { withoutMail = t }
        }
    }
}
