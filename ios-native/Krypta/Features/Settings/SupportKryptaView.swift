import StoreKit
import SwiftUI

/// Einstellungen → „Krypta unterstützen“: freiwilliges Trinkgeld.
/// Schaltet nichts frei (siehe TipJar).
struct SupportKryptaView: View {
    @State private var jar = TipJar()

    var body: some View {
        Form {
            Section {
                Text("Krypta ist kostenlos, ohne Werbung und ohne Tracker. Wenn du die Entwicklung unterstützen möchtest, kannst du ein Trinkgeld geben. Es ist freiwillig und schaltet nichts frei.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Section {
                if jar.items.isEmpty {
                    if jar.status == .unavailable {
                        Text("Trinkgeld ist gerade nicht verfügbar. Versuche es später noch einmal.")
                            .foregroundStyle(.secondary)
                    } else {
                        HStack {
                            Spacer()
                            ProgressView()
                            Spacer()
                        }
                    }
                } else {
                    ForEach(jar.items) { item in
                        Button {
                            Task { await jar.buy(item) }
                        } label: {
                            HStack(spacing: 12) {
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(item.name)
                                        .foregroundStyle(.primary)
                                    if !item.detail.isEmpty {
                                        Text(item.detail)
                                            .font(.caption)
                                            .foregroundStyle(.secondary)
                                    }
                                }
                                Spacer(minLength: 8)
                                if jar.status == .purchasing(item.id) {
                                    ProgressView()
                                } else {
                                    Text(item.price)
                                        .fontWeight(.semibold)
                                        .foregroundStyle(.tint)
                                }
                            }
                            .contentShape(Rectangle())
                        }
                        .buttonStyle(.plain)
                        .disabled(jar.isBusy)
                        .accessibilityIdentifier("tip.\(item.id)")
                    }
                }
            } footer: {
                Text("Bezahlt wird über deinen Apple-Account. Krypta erfährt dabei weder deinen Namen noch deine Zahlungsdaten.")
            }

            switch jar.status {
            case .thanks:
                Section {
                    Label("Danke! Dein Trinkgeld hilft, Krypta unabhängig zu halten.", systemImage: "heart.fill")
                        .foregroundStyle(.pink)
                }
            case .pending:
                Section {
                    Label("Der Kauf wartet noch auf eine Bestätigung.", systemImage: "clock")
                        .foregroundStyle(.secondary)
                }
            case .failed:
                Section {
                    Label("Der Kauf hat nicht geklappt. Versuche es später noch einmal.", systemImage: "exclamationmark.triangle")
                        .foregroundStyle(.orange)
                }
            default:
                EmptyView()
            }
        }
        .navigationTitle("Krypta unterstützen")
        .navigationBarTitleDisplayMode(.inline)
        .task { await jar.load() }
        .sensoryFeedback(.success, trigger: jar.status == .thanks)
    }
}
