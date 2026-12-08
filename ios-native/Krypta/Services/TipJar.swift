import Observation
import StoreKit

/// Freiwilliges Trinkgeld über den In-App-Kauf von Apple.
///
/// Drei Verbrauchsartikel, die nichts freischalten. Apple wickelt die Zahlung
/// ab; Krypta speichert dazu nichts, weder auf dem Gerät noch auf dem Server,
/// und schickt keine Belege an eigene Server. Keine anderen Bezahlwege, keine
/// Links zu externen Zahlungen (Guideline 3.1.1). Offengelegt in
/// docs/app-store/review-notes.md und in der Datenschutzerklärung.
@MainActor
@Observable
final class TipJar {
    static let productIDs = [
        "com.calcchat.ww.tip.small",
        "com.calcchat.ww.tip.coffee",
        "com.calcchat.ww.tip.large",
    ]

    enum Status: Equatable {
        case idle
        case loading
        case unavailable
        case purchasing(String)
        case thanks
        case pending
        case failed
    }

    /// Eine Zeile auf dem Trinkgeld-Bildschirm.
    struct Item: Identifiable, Equatable {
        let id: String
        let name: String
        let detail: String
        let price: String
    }

    private(set) var products: [Product] = []
    private(set) var items: [Item] = []
    var status: Status = .idle

    var isBusy: Bool {
        if case .purchasing = status { return true }
        return status == .loading
    }

    func load() async {
        guard items.isEmpty else { return }
        #if DEBUG
        // Nur Debug-Builds: feste Zeilen für Store-Bilder und das Prüfbild der
        // In-App-Käufe, ohne Verbindung zum App Store.
        if DemoMode.isStore {
            items = Self.demoItems
            return
        }
        #endif
        status = .loading
        do {
            let loaded = try await Product.products(for: Self.productIDs)
            products = loaded.sorted { $0.price < $1.price }
            items = products.map { Item(id: $0.id, name: $0.displayName, detail: $0.description, price: $0.displayPrice) }
            status = items.isEmpty ? .unavailable : .idle
        } catch {
            status = .unavailable
        }
    }

    func buy(_ item: Item) async {
        #if DEBUG
        if DemoMode.isStore {
            status = .thanks
            return
        }
        #endif
        guard let product = products.first(where: { $0.id == item.id }) else { return }
        status = .purchasing(product.id)
        do {
            switch try await product.purchase() {
            case .success(let verification):
                switch verification {
                case .verified(let transaction):
                    await transaction.finish()
                    status = .thanks
                case .unverified(let transaction, _):
                    await transaction.finish()
                    status = .failed
                }
            case .pending:
                status = .pending
            case .userCancelled:
                status = .idle
            @unknown default:
                status = .idle
            }
        } catch {
            status = .failed
        }
    }

    #if DEBUG
    private static var demoItems: [Item] {
        let german = Locale.current.language.languageCode?.identifier == "de"
        let detail = german ? "Unterstützt Krypta. Schaltet nichts frei." : "Supports Krypta. Unlocks nothing."
        return [
            Item(id: productIDs[0], name: german ? "Kleines Dankeschön" : "Small thank-you", detail: detail, price: "CHF 1.00"),
            Item(id: productIDs[1], name: german ? "Kaffee" : "Coffee", detail: detail, price: "CHF 3.00"),
            Item(id: productIDs[2], name: german ? "Großes Dankeschön" : "Big thank-you", detail: detail, price: "CHF 10.00"),
        ]
    }
    #endif

    /// Käufe, die außerhalb des Trinkgeld-Bildschirms fertig werden (etwa
    /// nach „Kaufen erlauben“ in der Familienfreigabe), still abschließen.
    /// Es wird nichts freigeschaltet und nichts angezeigt.
    nonisolated static func finishTransactionUpdates() async {
        for await update in Transaction.updates {
            switch update {
            case .verified(let transaction), .unverified(let transaction, _):
                await transaction.finish()
            }
        }
    }
}
