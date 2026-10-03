import KryptaMessenger
import SwiftUI

/// Ein Blatt (Anhang ansehen, Datei), aus Bildschirmfotos und Aufnahmen
/// herausgehalten wie die Chats. Blätter liegen außerhalb der geschützten Fläche darunter,
/// deshalb bekommt jedes seine eigene; die Umgebung reicht SwiftUI über die
/// Grenze nicht weiter, sie wird hier ausdrücklich übergeben.
///
/// `always`: unabhängig von der Einstellung.
///
/// Ohne Platzhalter: Blätter haben unter iOS 26 einen durchsichtigen
/// Glas-Hintergrund, „Inhalt geschützt" schimmerte sonst auf dem Display
/// durch. Im Bildschirmfoto ist das Blatt dann einfach leer.
struct ShieldedSheet<Content: View>: View {
    @Environment(AppModel.self) private var app
    @Environment(MessengerEngine.self) private var engine
    @Environment(\.dismiss) private var dismiss
    var always = false
    @ViewBuilder var content: () -> Content

    var body: some View {
        ScreenshotShield(isEnabled: always || app.screenshotShield, placeholder: false) {
            content()
                .environment(engine)
                .environment(app)
                // `dismiss` gilt drinnen nicht für dieses Blatt; so schon.
                .environment(\.closeSheet, CloseSheetAction { dismiss() })
        }
        .ignoresSafeArea()
    }
}

/// Schließt das Blatt, in dem eine Ansicht liegt, auch durch den
/// Screenshot-Schutz hindurch (siehe `ShieldedSheet`).
struct CloseSheetAction {
    let run: @MainActor () -> Void

    @MainActor
    func callAsFunction() { run() }
}

private struct CloseSheetKey: EnvironmentKey {
    static var defaultValue: CloseSheetAction? { nil }
}

extension EnvironmentValues {
    var closeSheet: CloseSheetAction? {
        get { self[CloseSheetKey.self] }
        set { self[CloseSheetKey.self] = newValue }
    }
}
