import FirebaseAuth
import Foundation

/// Wer Krypta löscht und neu lädt, findet ein leeres Krypta vor, wie nach
/// der Notfall-Löschung: kein Konto, keine Codes, die Einrichtung beginnt neu.
///
/// Auf iOS ist das nicht selbstverständlich. Der Schlüsselbund gehört dem
/// System und überlebt das Löschen der App: Identität, Geheim- und Löschcode,
/// Tresor-Passwort und die Anmeldung bei Firebase. Der Tresor im App-Ordner
/// ist dagegen weg. Ohne diesen Schritt fragte der Rechner nach dem alten
/// Code, und wer ihn nicht mehr weiß, käme auch durch Neuinstallieren nie
/// wieder hinein. Die Flutter-Fassung tat dasselbe (FreshInstallGuard).
///
/// Unterschieden wird über einen Merker in den UserDefaults. Sie liegen im
/// App-Ordner, verschwinden also mit der App und überleben jedes Update.
enum FreshInstall {
    private static let markerKey = "install.marker"

    /// Erster Start dieser Installation, und im Schlüsselbund liegt noch ein
    /// Konto aus einer gelöschten. Setzt den Merker; danach immer `false`.
    ///
    /// Ist das Ergebnis `true`, ist die Löschung schon vorgemerkt
    /// (`EmergencyWipe`): Wird die App mittendrin beendet, macht der nächste
    /// Start weiter. Nur bei entsperrtem Gerät aufrufen, sonst sind
    /// UserDefaults und Schlüsselbund nicht lesbar.
    static func foundLeftovers() -> Bool {
        let defaults = UserDefaults.standard
        guard !defaults.bool(forKey: markerKey) else { return false }
        // Den Merker kennen Fassungen bis 5.0.0 (114) und die Flutter-App nicht.
        // Ein Update von dort erkennt man an den Daten im App-Ordner, die eine
        // frisch geladene App nicht haben kann. Ohne diese Unterscheidung
        // räumte ausgerechnet das Update jedem Bestandsnutzer sein Konto weg.
        let appData = FileVault.exists || FlutterMigration.hasStore
        let leftovers = !appData && (Keychain.hasEntries || FlutterMigration.hasLeftovers || Auth.auth().currentUser != nil)
        if leftovers {
            EmergencyWipe.markPending(userId: Keychain.string(.userId) ?? Auth.auth().currentUser?.uid)
        }
        defaults.set(true, forKey: markerKey)
        return leftovers
    }
}
