import Foundation

/// „Krypta weiterempfehlen“ und „Krypta bewerten“.
///
/// Der Einladungslink zeigt auf die Webseite (`krypta-site/app.html`). Sie
/// leitet ein iPhone sofort in den App Store weiter, mit der
/// Kampagnenkennung `ct=invite`, damit App Analytics in App Store Connect
/// Downloads aus Einladungen zählt. Android-Geräte schickt sie zu Google
/// Play, sobald es Krypta dort gibt. Die Seite setzt keine Cookies und zählt
/// nichts; die App selbst erfährt nicht, wer einen Link öffnet. Einladungen
/// bringen keine Belohnung.
enum Invite {
    /// Link, den die App beim Weiterempfehlen teilt.
    static let inviteURL = URL(string: "https://marco-p-keller.github.io/krypta-site/app.html")!

    /// Öffnet direkt die Seite zum Schreiben einer Bewertung.
    static let reviewURL = URL(string: "https://apps.apple.com/app/id6754332196?action=write-review")!

    static var message: String {
        String(localized: "Lass uns auf Krypta schreiben: Ende-zu-Ende-verschlüsselt, ohne Telefonnummer. Hol dir die App:")
    }

    /// Text für „Kennung teilen“: Kennung plus Link zur App.
    static func shareText(userId: String) -> String {
        String(localized: "Meine Krypta-Kennung: \(userId)") + "\n" + String(localized: "Krypta laden:") + " " + inviteURL.absoluteString
    }
}
