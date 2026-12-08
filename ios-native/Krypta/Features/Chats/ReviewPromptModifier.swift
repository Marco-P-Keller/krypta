import StoreKit
import SwiftUI

/// Bittet beim Erscheinen der Chatliste um eine Bewertung, wenn ReviewPrompt
/// einen guten Moment meldet: nur im entsperrten Messenger, nie über Rechner,
/// Sperre oder Abdeckung. Eigene Datei, weil StoreKit einen Typ `Message`
/// mitbringt, der mit dem des Messengers kollidiert.
private struct ReviewPromptOnAppear: ViewModifier {
    @Environment(AppModel.self) private var app
    @Environment(\.requestReview) private var requestReview

    func body(content: Content) -> some View {
        content.onAppear {
            guard ReviewPrompt.isDue, app.phase == .unlocked, !app.privacyCover else { return }
            ReviewPrompt.markAsked()
            Task { @MainActor in
                try? await Task.sleep(for: .seconds(1))
                guard app.phase == .unlocked, !app.privacyCover else { return }
                requestReview()
            }
        }
    }
}

extension View {
    func askForReviewWhenDue() -> some View { modifier(ReviewPromptOnAppear()) }
}
