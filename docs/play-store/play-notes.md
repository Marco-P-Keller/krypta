# Google Play: alles für die Play Console (Krypta Chat für Android 5.0.1 (117))

Gegenstück zu `docs/app-store/review-notes.md`. Diese Datei ist die
**verbindliche Liste der Android-Funktionen** und die Quelle für alle Angaben in
der Play Console. Wer eine Funktion baut oder ändert, trägt sie hier im selben
Commit nach. Es gelten dieselben Regeln wie für iOS (`CLAUDE.md`): nichts
Verstecktes, keine Fernschalter, keine Krypto- oder Wallet-Funktionen, ehrliche
Store-Texte.

---

## 1. App

| Feld | Wert |
|---|---|
| Paketname | `com.calcchat.ww` (gleich wie die iOS-Bundle-ID) |
| Firebase-App | `1:744728658266:android:42565a00190cca971db363` (Projekt `kryptaecc`) |
| Version | 5.0.1 (versionCode 117) |
| Play-Konto | „Connexa GmbH (CH)“, Organisationskonto, Konto-ID 7671325329951612027, Google-Konto marco.p.keller@gmail.com (angelegt 08.12.2026; das alte Konto 5720145024239455182 auf contact.connexagmbh@gmail.com wurde im Juli 2026 wegen Inaktivität geschlossen) |
| Upload-Schlüssel | `~/.krypta-android/upload-keystore.jks` + `key.properties` (nicht im Repo; sichern!). Play App Signing verwaltet den App-Signaturschlüssel. |
| Standardsprache | Deutsch (de-DE) |
| Kategorie | Kommunikation |
| Preis | Kostenlos, keine In-App-Käufe in 5.0.1 |
| Kontakt-E-Mail | support@connexa-gmbh.ch |
| Webseite | https://marco-p-keller.github.io/krypta-site/ |
| Datenschutz | https://marco-p-keller.github.io/krypta-site/privacy-android.html |

## 1a. Entwicklerkonto (Stand 08.12.2026)

| Feld | Wert |
|---|---|
| Entwicklername (öffentlich) | Connexa GmbH (CH) („Connexa GmbH“ ist bei Google schon vergeben) |
| Organisation | Connexa GmbH, Wilerstrasse 82, 8370 Sirnach, Schweiz; D-U-N-S 487327100 (aus dem Google-Zahlungsprofil „Connexa GmbH“, das auch AdSense und Google Cloud nutzen) |
| Öffentliches Profil | Telefon +41 78 695 12 09, E-Mail support@connexa-gmbh.ch (bestätigt) |
| Kontakt nur für Google | Marco Keller, support@connexa-gmbh.ch, private Handynummer (nicht öffentlich) |
| Website | https://connexa-gmbh.ch, bestätigt über die Google Search Console (Domain-Property von marco.p.keller@gmail.com, TXT-Eintrag `google-site-verification=…` bei Cloudflare; **nicht löschen**) |
| Weitere angegebene Konten | contact.connexagmbh@gmail.com (altes Play-Konto, per Code bestätigt) |
| Firmennachweis | Handelsregisterauszug Thurgau vom 08.12.2026 (`~/Downloads/Connexa-Handelsregister/`) |
| Händlerstatus | **Händler** (08.12.2026). Angezeigt im EWR/UK unter „Über den Anbieter“, weltweit unter „App-Support“: Connexa GmbH, Wilerstrasse 82, 8370 Sirnach, support@connexa-gmbh.ch, +41 78 695 12 09, D-U-N-S 487327100. Pro App muss der Händlerstatus zusätzlich unter „App-Inhalte“ bestätigt werden. |

Stand 08.12.2026, 22:30: Firmennachweis und Ausweis sind hochgeladen, Google prüft die Identität
(einige Tage, Mail an marco.p.keller@gmail.com). Danach SMS-Bestätigung beider Nummern (Codes gibt
der User ein). Erst dann lassen sich Apps anlegen (Abschnitt 5).

Stand 20.12.2026: Identität am 09.12.2026 bestätigt. App angelegt (App-ID 4976314937178855386) und
**am 20.12.2026 um 22:10 zur Prüfung eingereicht**, siehe Abschnitt 8.

## 2. Funktionen der Android-App (5.0.1)

- 1:1-Chats, Ende-zu-Ende-verschlüsselt (X3DH + Double Ratchet, XChaCha20-Poly1305).
  Kontakte per QR-Code oder Kennung; Fremde können nur eine Anfrage schicken.
- Löschfristen, „nach dem Lesen löschen“, „einmal ansehen“, passwortgeschützte Nachrichten (Argon2id).
- Sicherheitsnummern und Key Transparency.
- Rechner-Tarnung (optional, bei der Einrichtung angeboten): Geheimcode + „=“ öffnet die Chats;
  Löschcode + „=“ löscht alles.
- Entsperren per Biometrie, Tresor-Passwort (fünf Fehlversuche löschen alles), Notfall-Löschung,
  „Konto & Daten löschen“ in den Einstellungen.
- FLAG_SECURE: keine Bildschirmfotos und Aufnahmen in der App.
- Mitteilungen ohne Absender und Inhalt („Du hast eine neue Nachricht erhalten“).
- **Neu in 5.0.1:** Melden (Nachricht lange drücken › „Melden“, Chat-Einstellungen › „Kontakt melden“,
  Flagge an einer Kontaktanfrage), per E-Mail an support@connexa-gmbh.ch mit Kennungen und ggf.
  Nachrichtentext, wahlweise mit Blockieren. „Krypta weiterempfehlen“ und „Krypta bewerten“ in den
  Einstellungen, „Freunde einladen“ in der leeren Chatliste. Steuernachrichten wecken kein Gerät mehr
  (`p.nt = ""`, wie iOS). Paketname `com.calcchat.ww`. Datenschutzerklärung Dezember 2026.
- **Nicht auf Android (nur iOS):** Gruppen, Anhänge, Antworten/Reaktionen/Bearbeiten, Suche,
  Stummschalten, Anpinnen, Archiv, Sealed Sender, automatisches Löschen nach Zeit, Trinkgeld.
  Die iOS-App schickt Android-Kontakten nur Text (`understandsExtras`), deshalb bleibt der Austausch sauber.
- Sprachen: de, en, fr, it, es, nl, pt.

## 3. Store-Eintrag

Fremde Marken nicht nennen. Nur Funktionen nennen, die im Build sind.

### Deutsch (Standard)

- **Titel** (26/30): `Krypta: Sicherer Messenger`
- **Kurzbeschreibung** (≤ 80): `Verschlüsselt chatten ohne Telefonnummer. Auf Wunsch als Rechner getarnt.`
- **Beschreibung:**

```text
Krypta Chat ist ein privater Messenger mit Ende-zu-Ende-Verschlüsselung. Ohne Telefonnummer, ohne E-Mail, ohne Tracker, ohne Werbung. Auf Wunsch öffnet sich Krypta als voll funktionierender Rechner, und erst dein Geheimcode öffnet die Chats.

EIN RECHNER MIT GEHEIMNIS (OPTIONAL)
Bei der Einrichtung kannst du Krypta als Rechner tarnen, der wirklich rechnet. Dein eigener Geheimcode und dann „=“ öffnen deine Chats. Ein separater Löschcode löscht im Ernstfall sofort alles.

KEINE TELEFONNUMMER, KEINE E-MAIL
Du brauchst kein Konto mit Namen. Krypta erstellt eine anonyme Kennung, Kontakte fügst du per QR-Code oder Kennung hinzu. Fremde können dir nur eine Anfrage schicken, die du annehmen musst.

SPURLOS ZUGESTELLT
Jede Nachricht ist Ende-zu-Ende-verschlüsselt: Nur du und dein Gegenüber können sie lesen, nicht der Server und nicht wir. Nachrichten werden vom Server gelöscht, sobald dein Kontakt sie empfangen hat. Löschfristen, „nach dem Lesen löschen“, „einmal ansehen“ und passwortgeschützte Nachrichten geben dir die Kontrolle darüber, wie lange etwas existiert.

SCHUTZ FÜR DEIN GERÄT
• Entsperren mit Fingerabdruck oder Gesichtserkennung und ein zusätzliches Tresor-Passwort
• Die Notfall-Löschung löscht auf Wunsch sofort alles
• Bildschirmfotos und Aufnahmen sind in Krypta gesperrt
• Mitteilungen verraten weder Absender noch Inhalt

AUCH MIT DEM IPHONE
Krypta gibt es auch für das iPhone, und du schreibst mit Kontakten auf beiden Systemen. Gruppen, Anhänge und Reaktionen gibt es vorerst nur in der iPhone-App.

NACHPRÜFBARE SICHERHEIT
X3DH und Double Ratchet, XChaCha20-Poly1305, Argon2id. Sicherheitsnummern und Key Transparency zeigen, ob sich jemand zwischen euch geschaltet hat.

KEINE TRACKER, KEINE WERBUNG
Krypta enthält keine Analyse-Werkzeuge und keine Werbung.

SICHER MITEINANDER
Kontakte und Nachrichten lassen sich direkt im Chat melden und blockieren. Wir prüfen jede Meldung.

Krypta Chat wird von der Connexa GmbH in der Schweiz entwickelt.
Datenschutz: https://marco-p-keller.github.io/krypta-site/privacy-android.html
```

### English

- **Title** (29/30): `Krypta Chat: Secure Messenger`
- **Short description** (≤ 80): `Encrypted chat with no phone number. Optionally disguised as a calculator.`
- **Description:**

```text
Krypta Chat is a private messenger with end-to-end encryption. No phone number, no email, no trackers, no ads. If you like, Krypta opens as a fully working calculator, and only your secret code opens your chats.

A CALCULATOR WITH A SECRET (OPTIONAL)
During setup you can disguise Krypta as a calculator that really calculates. Your own secret code followed by "=" opens your chats. A separate erase code deletes everything instantly if you ever need it.

NO PHONE NUMBER, NO EMAIL
You don't need an account with your name. Krypta creates an anonymous ID; you add contacts by QR code or ID. Strangers can only send you a request that you have to accept.

DELIVERED WITHOUT A TRACE
Every message is end-to-end encrypted: only you and the person you write to can read it, not the server and not us. Messages are deleted from the server as soon as your contact has received them. Disappearing messages, delete after reading, view once and password-protected messages let you decide how long something exists.

PROTECTION FOR YOUR DEVICE
• Unlock with fingerprint or face recognition, plus an additional vault password
• Emergency delete erases everything instantly if you choose
• Screenshots and screen recordings are blocked inside Krypta
• Notifications reveal neither sender nor content

ALSO WITH IPHONE
Krypta is also available for iPhone, and you can chat with contacts on both systems. Groups, attachments and reactions are currently available only in the iPhone app.

VERIFIABLE SECURITY
X3DH and Double Ratchet, XChaCha20-Poly1305, Argon2id. Safety numbers and key transparency show whether anyone has come between you.

NO TRACKERS, NO ADS
Krypta contains no analytics tools and no advertising.

SAFE TOGETHER
Contacts and messages can be reported and blocked right in the chat. We review every report.

Krypta Chat is developed by Connexa GmbH in Switzerland.
Privacy policy: https://marco-p-keller.github.io/krypta-site/privacy-android-en.html
```

## 4. App-Inhalte (Play Console › Richtlinie › App-Inhalte)

So am 20.12.2026 in der Play Console eingetragen:

- **Datenschutzerklärung:** https://marco-p-keller.github.io/krypta-site/privacy-android.html
- **Anmeldedaten** (früher „App-Zugriff“): „Ja, Teile sind eingeschränkt“, weil QR-Codes, Biometrie
  und ein zweites Gerät vorkommen. Keine Zugangsdaten, nur diese Anleitung (Name „No login:
  anonymous account on first launch“, Feld max. 500 Zeichen; Knopfnamen aus `lib/l10n/app_en.arb`):

```text
No login or password: an anonymous account is created on first launch. Setup: the calculator disguise and biometric unlock are optional; tap "Skip" to open the chats directly. With the calculator, type your secret code and press "="; the separate delete code erases all data. Chatting needs a second device: New Chat > "My QR Code" on one, "Scan QR" (or "Add contact by ID") on the other, then accept the request. Report: long-press a received message > "Report" (email to support@connexa-gmbh.ch).
```

- **Anzeigen:** Nein. **Werbe-ID:** Nein (keine `AD_ID`-Berechtigung im Manifest).
- **Einstufung (IARC, 20.12.2026):** Kontakt support@connexa-gmbh.ch, Kategorie „Sozial oder
  kommunikativ“ › „Kommunikativ“ (Kontakte, die man kennt). Standort teilen: Nein. Digitale Käufe: Nein.
  Blockieren: Ja. Melden: Ja. Chatmoderation: Nein (Ende-zu-Ende, niemand liest mit). Nur
  eingeladene Kontakte: Ja (Fremde nur per Anfrage). Ergebnis u. a. ESRB „Jedes Alter“, ClassInd „L“,
  interaktives Element „Chats“. Die IARC-Nutzungsbedingungen hat der User freigegeben.
- **Zielgruppe:** **nur 18 Jahre und älter** (ursprünglich war 13+ geplant). Grund: Sobald 13- bis
  17-Jährige dabei sind, zeigt Google die Familien-Richtlinie an („in einigen Ländern als Kinder
  angesehen“), und die verträgt sich nicht mit einem anonymen Messenger mit freien Chats unter
  Fremden. Die Option „Minderjährige sperren“ ist nicht gesetzt; die Altersfreigabe kommt aus IARC.
- **Datensicherheit:**
  - Erhoben: Nutzer-IDs (anonyme Firebase-Kennung; Zwecke: App-Funktionen, Betrugsprävention/
    Sicherheit, Kontoverwaltung) und Geräte- oder andere IDs (Push-Token; Zweck: App-Funktionen).
    Beide nicht geteilt, erforderlich, nicht sitzungsspezifisch, verschlüsselt übertragen.
  - Nachrichten: Ende-zu-Ende-verschlüsselt, für uns nicht lesbar. Laut Google-Hilfe (answer/10787469)
    müssen solche Daten nicht offengelegt werden.
  - Meldungen schickt der Nutzer selbst per E-Mail aus seiner Mail-App.
  - Konto: „Sonstiger“ (anonymes Konto beim ersten Start), Löschseite
    https://marco-p-keller.github.io/krypta-site/delete-account.html. In der App: „Konto & Daten löschen“.
  - Keine Weitergabe; Google Firebase ist Auftragsverarbeiter.
- **Finanzfunktionen, Gesundheit, Behörden-App:** Nein.
- **Händlerstatus auf App-Ebene:** Ja (wie das Konto). Nutzungsbedingungen-URL: keine (gibt es nicht).
- **Store-Einstellungen:** Kategorie Kommunikation; öffentlicher Kontakt support@connexa-gmbh.ch,
  +41 78 695 12 09, Website https://marco-p-keller.github.io/krypta-site/.

## 5. Ablauf Veröffentlichung

1. App in der Play Console anlegen („Krypta: Sicherer Messenger“, App, kostenlos).
2. App-Inhalte (Abschnitt 4) und Store-Eintrag (Abschnitt 3) ausfüllen, Grafiken hochladen
   (Symbol 512×512, Vorstellungsgrafik 1024×500, mind. 2 Handy-Screenshots aus der Android-App).
3. AAB (`build/app/outputs/bundle/release/app-release.aab`) in einen Test-Track laden,
   Play App Signing annehmen.
4. Bei einem persönlichen Konto, das nach Nov. 2023 erstellt wurde: geschlossener Test mit
   mindestens 12 Testern über 14 Tage, erst dann Produktion. Organisationskonten sind davon ausgenommen.
5. Produktion: Release erstellen, Länder wählen, zur Prüfung senden.

## 6. Prüfung vor jedem Upload

- `flutter analyze lib` ohne Befund, `flutter test` grün.
- Keine Krypto-/Wallet-Begriffe im Quelltext und im AAB (`scripts/app_review_guard.sh --source`
  deckt den nativen iOS-Code ab; für Dart siehe Abschnitt 7 von `CLAUDE.md` sinngemäß).
- Diese Datei und die Store-Texte passen zum Build.

## 7. Test im Emulator (08.12.2026)

Zwei Emulatoren (Android 15, 1080×2400 und 1080×1920), Release-Build mit Upload-Schlüssel,
echter Server (`kryptaecc`):

- Einrichtung mit und ohne Rechner-Tarnung, Geheimcode + „=“ öffnet die Chats (die Argon2id-Prüfung
  dauert im Emulator einige Sekunden), Rückkehr aus einer anderen App sperrt wieder.
- Kontakt per Kennung, Anfrage, Annehmen, Nachrichten in beide Richtungen, Zustell- und
  Lesebestätigungen; Steuernachrichten mit `nt = ""` lösen keinen Push aus (Cloud-Function-Laufzeit 3 ms).
- Melden an Anfrage, Kontakt und Nachricht: Dialog wie iOS, „Nur melden“ öffnet die Mail-App mit
  mailto an support@connexa-gmbh.ch. Teilen „Freunde einladen“ mit Link `app.html`.
- Behoben: Kontaktseite war auf 1080×1920 nicht scrollbar, „Chat leeren“ unerreichbar.
- **Bekannt (schon vor 5.0.1 vorhanden):** In der allerersten Sitzung direkt nach der Einrichtung
  ohne Rechner-Tarnung zeigt ein geöffneter Chat neue eingehende Nachrichten erst nach erneutem
  Öffnen; die Chatliste ist aktuell, nach einem Neustart läuft alles live. Nichts geht verloren.
  Für das nächste Update untersuchen.
- Hinweis: `registerScreenCaptureCallback` braucht ab Android 14 die Berechtigung
  `DETECT_SCREEN_CAPTURE`; die Erkennung meldet ohne sie eine Ausnahme (FLAG_SECURE schützt trotzdem).


## 8. Einreichung 5.0.1 (117) (20.12.2026)

- App „Krypta: Sicherer Messenger“, Paket `com.calcchat.ww`, App-ID 4976314937178855386, kostenlos.
  Die beiden Pflicht-Erklärungen beim Anlegen (Programmrichtlinien, US-Exportbestimmungen) hat der
  User selbst angehakt.
- Vor dem Upload: `scripts/app_review_guard.sh --source` „Keine Treffer“. AAB mit derselben Begriffsliste
  per `strings` geprüft (libapp.so, dex, Ressourcen): nur ein Zufallstreffer in Binärdaten, keine Wallet.
  Das AAB ist nach dem letzten Code-Commit (f945cab) gebaut, SHA-256 `0075e2a8…34a9b5`.
- Store-Eintrag: Deutsch (Standard) und Englisch (en-US), Texte aus Abschnitt 3. Grafiken: Symbol,
  Vorstellungsgrafik DE (EN-Eintrag: `feature-en.jpg`), 6 Handy-Screenshots DE in der Reihenfolge 1 bis 6.
  KI-Kennzeichnung: keine (Grafiken sind gerendert bzw. Emulator-Aufnahmen).
- Produktion, vollständiger Roll-out, Release-Name „117 (5.0.1)“, Versionshinweise DE/EN („Erste
  Version für Android …“). Play App Signing mit von Google erzeugtem Schlüssel (Standard).
- Länder: 175 plus „Rest der Welt“, **ohne Frankreich** (ANSSI-Erklärung fehlt, wie bei iOS) und
  **ohne China**. „Verwaltete Veröffentlichung“ ist aus: nach der Freigabe geht die App sofort live.
- Upload-Weg: Das Chrome-Werkzeug nimmt höchstens 10 MB pro Aufruf. Das 59-MB-AAB ging deshalb in 7
  Teilen in ein Hilfsfeld der Seite und wurde dort zusammengesetzt; der SHA-256 stimmte mit dem
  Original überein, danach per `DataTransfer` an das Upload-Feld der Console übergeben.
- **Offen nach der Freigabe:** `PLAY_URL` in `scripts/website/build_site.py` setzen
  (https://play.google.com/store/apps/details?id=com.calcchat.ww) und die Krypta-Seite neu erzeugen.
- **Offen fürs nächste Update:** `lib/theme/app_typography.dart` lädt die Schrift Inter zur Laufzeit von
  `fonts.gstatic.com` (siehe `docs/audit/2026-08-ios-apple-conformance.md`, 6.2). Das überträgt die
  IP-Adresse an Google und steht nicht in der Datenschutzerklärung. Empfehlung: Inter als Asset
  mitliefern (`GoogleFonts.config.allowRuntimeFetching = false`) oder Systemschrift.
