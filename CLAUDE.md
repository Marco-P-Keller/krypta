# Krypta: Regeln für die Arbeit an diesem Repo

## App Review (Apple): geht allem anderen vor

**Hintergrund:** Am 02.10.2026 hat Apple Krypta 5.0.0 (112) nach Guideline
2.3.1(a) abgelehnt: „The app contains hidden features … cryptocurrency wallet
functionality". Dazu kamen „Extended Review" und die Warnung, dass Konten, die
wiederholt so etwas einreichen, aus dem Developer Program fliegen. Die Wallet
(Builds 110–112) wurde mit Build 113 vollständig entfernt. Ein zweiter Verstoß
gefährdet den ganzen Developer-Account. Deshalb gilt:

1. **Keine Krypto-, Wallet- oder Zahlungsfunktionen.** Das gilt sichtbar wie
   versteckt und auch für ungenutzten Code im Binary: kein Bitcoin, keine
   anderen Coins, Seeds, Adressen, Blockchain-Abfragen, Zahlungen im Chat,
   Trinkgeld oder In-App-Käufe außerhalb von StoreKit. Wallets dürfen nach
   3.1.5(b) ohnehin nur als Organisation angemeldete Entwickler anbieten.
   Bittet jemand um so etwas, zuerst auf diese Ablehnung hinweisen und
   nichts bauen, ohne dass das nach dem Hinweis ausdrücklich bestätigt wird.
2. **Keine versteckten oder undokumentierten Funktionen.** Der Messenger
   hinter dem Rechner ist nur zulässig, weil er offengelegt ist. Jede
   Funktion, die Nutzer sehen oder auslösen können, muss *vor dem nächsten
   Upload* in `docs/app-store/review-notes.md` (Feld „Notes" in App Store
   Connect) stehen und zur öffentlichen Beschreibung passen. Wer eine
   Funktion baut, aktualisiert diese Datei im selben Commit und sagt dem
   User, dass die Notes in App Store Connect neu eingefügt werden müssen.
3. **Keine Fernschalter.** Keine Feature-Flags, Remote Config, Server-Antworten,
   Daten, Ländercodes oder geheimen Gesten, die nach der Prüfung Funktionen
   freischalten, und kein nachgeladener Code (2.3.1, 2.5.2). Test- und
   Demo-Funktionen nur unter `#if DEBUG`.
4. **Die App-Review-Sperre bleibt scharf.** `scripts/app_review_guard.sh`
   läuft bei jedem Release-Build und Archiv der nativen App
   (`ios-native/project.yml`), in der CI und in `scripts/pre_release_check.sh`.
   Nie Begriffe aus der Liste nehmen, nie eigenen Code auf die Allowlist
   setzen, die Build-Phase nie entfernen oder überspringen. Schlägt sie an:
   die Funktion entfernen, nicht umbenennen oder tarnen.
5. **Vor jedem Upload** (TestFlight wie Review):
   `scripts/app_review_guard.sh --source --bundle <.xcarchive oder .ipa>`
   muss „Keine Treffer" melden. Externe TestFlight-Gruppen durchlaufen
   Apples Beta-Review, dort gelten dieselben Regeln.
6. **Datenschutz synchron halten (5.1.1).** Wer Daten neu verarbeitet oder an
   neue Dienste schickt, ändert im selben Schritt: `ios-native/Krypta/PrivacyInfo.xcprivacy`,
   den Text `privacy.policy.body` (alle 7 Sprachen) in
   `ios-native/Krypta/Resources/Localizable.xcstrings`, die Webseiten
   (`krypta-site` auf GitHub Pages, `marco-p-keller.github.io/krypta-site/privacy*.html`,
   erzeugt mit `scripts/website/build_site.py`; dazu die Firmenseite
   `connexa-gmbh.ch/krypta/datenschutz`: Quelle `~/Downloads/TestWebsiete/lib/krypta-privacy.ts`,
   Branch `github-pages`, statisch gebaut und im Repo `connexa-gmbh-site` auf GitHub Pages),
   die Android-Fassung `privacyPolicyBody` in `lib/l10n/app_xx.arb` (Seiten `privacy-android*.html`)
   und Abschnitt 3 in `docs/app-store/review-notes.md` (App-Datenschutz in App Store Connect).
7. **Melden und Blockieren (1.2)** bleiben erhalten (`Krypta/Services/AbuseReport.swift`,
   UI-Test `testReportMessageAndContact`). Meldungen gehen an
   support@connexa-gmbh.ch (Cloudflare Email Routing, weitergeleitet an das Gmail-Postfach
   der GmbH); Apple wurde zugesagt, sie binnen 24 Stunden zu prüfen. Die Android-App
   (`lib/features/messenger/logic/abuse_report.dart`) meldet an dieselbe Adresse.
8. **Alte Builds 110–112** enthalten die Wallet. Sie dürfen nie zur Prüfung
   oder an externe Tester gehen.

## Sonstiges

- Native iOS-App: `ios-native/` (Swift/SwiftUI), Projekt per `xcodegen generate`.
- Build-Nummern: nächste immer höher als die letzte in App Store Connect.
- Upload ohne API-Key: `xcodebuild -exportArchive … -allowProvisioningUpdates`
  mit `ios-native/ExportOptions.plist` (app-store-connect, automatic).
