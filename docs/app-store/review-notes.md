# App Review: alles für App Store Connect (5.0.0 (114), ohne Wallet)

Diese Datei ist die **verbindliche Liste aller Funktionen**, die Apple kennen
muss (Guideline 2.3.1), und die Quelle für alle Angaben in App Store Connect.
Jede neue oder geänderte Funktion wird hier im selben Commit nachgetragen,
danach werden die Texte in App Store Connect neu eingefügt (siehe `CLAUDE.md`,
„App Review").

---

## 1. Notes for Review

App Store Connect → App → 5.0.0 → App Review Information → Notes.
Etwa 2.800 Zeichen, die Grenze liegt bei 4.000.

```text
Krypta Chat is an end-to-end encrypted messenger (X3DH + Double Ratchet) by Connexa GmbH, Switzerland. It contains no cryptocurrency, wallet or payment functionality; the wallet found in build 112 has been removed completely from code and binary.

COMPLETE FEATURE LIST
- 1:1 and group chats, end-to-end encrypted. Contacts are added by QR code or user ID; strangers can only send a contact request, which must be accepted before any message is shown.
- Photos, videos, voice messages and files, encrypted.
- Replies, reactions, editing, search, mute, pin, archive.
- Disappearing messages, delete after reading, view once, password-protected messages.
- Safety numbers and key transparency.
- Push notifications show only the sender's name, never content.
- Screenshot/recording protection.

SAFETY AND MODERATION (Guideline 1.2)
- Block: contact screen > "Block Contact".
- Report: long-press any received message > "Report", or contact screen > "Report Contact", or "Report" under an incoming contact request. Reports go by email to support@connexa-gmbh.ch with the reported user ID and, for a message, its text; the user can also block in the same step.
- Support contact in Settings > "Support and Reports".
- We review reports within 24 hours and suspend offending accounts server-side.

PRIVACY FEATURES (all optional, explained in the app)
- Calculator disguise, offered during setup: the app opens as a working calculator; the user's own secret code followed by "=" opens the chats.
- Erase code, set with the secret code: typing it followed by "=" erases all data and the account.
- Face ID lock; vault password (five wrong entries erase all data).
- Emergency button inside the app (not on the calculator): press and hold 0.6 s to erase everything; a short tap only shows a hint.
- Optional auto-erase if not unlocked for a chosen number of days (off by default).
- "Erase Everything" in Settings deletes the account (Guideline 5.1.1(v)).
The home-screen name is "Krypta Chat"; the app does not hide its identity.

HOW TO REVIEW
1. Launch, tap through the welcome screens. No login: an anonymous account is created.
2. At "Disguise as a calculator?" choose "Continue Without Disguise" to go straight to the messenger, or "Set Up Disguise" and pick your own secret code (e.g. 1234) and a different erase code (e.g. 9999).
3. With the disguise, type the secret code, then "=", to open the chats. Typing the erase code deletes the test account immediately (the app then starts over).
4. Face ID and notifications can be skipped.
5. Messaging needs a second account: install on a second device, tap the compose button > "Show My Code" on one device and "Scan QR Code" on the other. We can provide a screen recording on request.

Privacy policy: https://connexa-gmbh.ch/krypta/datenschutz
Contact: support@connexa-gmbh.ch
```

---

## 2. Antwort auf die Ablehnung

Gesendet am 04.10.2026 im Verlauf der Übermittlung, Wortlaut:

```text
Hello App Review team,

thank you for the review.

We have removed the cryptocurrency wallet functionality from Krypta Chat completely. Build 114 (version 5.0.0) contains no wallet, cryptocurrency or payment code, user interface, strings or network connections to blockchain services. We have also removed every reference to a wallet from the App Store description, promotional text and What's New, and added an automated check to our build process that fails any release build containing such functionality.

Build 114 also adds reporting of users and messages (Guideline 1.2), a support contact in Settings, a privacy manifest and an updated privacy policy (https://connexa-gmbh.ch/krypta/datenschutz).

The Notes for Review now describe every feature of the app with step-by-step instructions, including the optional calculator disguise and the optional data-erasing safety features.

We apologize for the oversight and are resubmitting build 114.

Best regards
Marco Keller
Connexa GmbH
```

---

## 3. App-Datenschutz (App Store Connect → App-Datenschutz)

Muss zu `ios-native/Krypta/PrivacyInfo.xcprivacy` passen.

- **Tracking:** Nein.
- **Datenerfassung:** Ja. Für jeden Typ gilt: *Mit der Identität verknüpft: Ja · Tracking: Nein · Zweck: App-Funktionalität*.

| Kategorie | Datentyp |
|---|---|
| Kennungen | Nutzer-ID (anonyme Firebase-Kennung) |
| Kennungen | Geräte-ID (Push-Token) |
| Nutzerinhalte | E-Mails oder Textnachrichten |
| Nutzerinhalte | Fotos oder Videos |
| Nutzerinhalte | Audiodaten |
| Nutzerinhalte | Andere Nutzerinhalte (Dateien) |

Nicht ankreuzen: Kontaktdaten, Standort, Finanzdaten, Kontakte (Adressbuch),
Browserverlauf, Suchverlauf, Nutzungsdaten, Diagnose, Käufe.

---

## 4. Weitere Felder in App Store Connect

| Feld | Wert |
|---|---|
| Datenschutzrichtlinie-URL | `https://connexa-gmbh.ch/krypta/datenschutz` (Seite muss vorher live sein, siehe unten) |
| Support-URL | `https://connexa-gmbh.ch/support` |
| Marketing-URL | leer lassen |
| Copyright | `2026 Connexa GmbH` |
| Kategorie | Primär: Soziale Netze · Sekundär: Dienstprogramme |
| Altersfreigabe | Fragebogen ehrlich: Nutzer-generierte Inhalte **Ja**, Messaging/Chat **Ja**, alles andere Nein. Apple vergibt daraus die Freigabe (meist 13+ oder höher). |
| Verschlüsselung (pro Build) | „Standardmäßige Verschlüsselungsalgorithmen statt oder zusätzlich zu Apples" → „Vertrieb in Frankreich?" **Nein** (stimmt, solange Frankreich nicht verfügbar ist). Mit „Ja" verlangt Apple Unterlagen. |
| Verfügbarkeit | 173 Länder. **China (Festland)** entfernt (keine ICP-Registrierung, Messenger-Lizenz). **Frankreich** vorübergehend entfernt, weil Frankreich mit Standard-Verschlüsselung eine ANSSI-Erklärung verlangt (siehe unten). |
| Login für die Prüfung | „Anmeldung erforderlich": **Nein** |

---

## 5. Store-Texte

Fremde Marken wie WhatsApp, Signal, Threema oder Telegram dürfen nicht in
Keywords oder Beschreibung stehen (Guideline 2.3.7). Es dürfen nur Funktionen
genannt werden, die in Build 114 wirklich drin sind.

### Deutsch

- **Name** (30): `Krypta Chat`
- **Untertitel** (30): `Privat chatten, sicher löschen`
- **Keywords** (100): `messenger,verschlüsselt,privat,sicher,chat,ende-zu-ende,rechner,tarnung,datenschutz,anonym,löschen`
- **Werbetext** (170): `Ende-zu-Ende-verschlüsselt, ohne Telefonnummer, ohne Tracker. Nachrichten verschwinden vom Server, sobald sie angekommen sind.`
- **Neu in dieser Version:**

```text
Krypta ist jetzt eine komplett neue, native iPhone-App:
• Gruppenchats, Fotos, Videos, Sprachnachrichten und Dateien, Ende-zu-Ende-verschlüsselt
• Antworten, Reaktionen, Bearbeiten, Suche, Archiv
• Mitteilungen mit Absender, aber nie mit Inhalt
• Kontakte und Nachrichten melden und blockieren
• Notfallknopf und automatisches Löschen
```

- **Beschreibung:**

```text
Krypta Chat ist ein Messenger für alle, denen Privatsphäre wichtig ist. Jede Nachricht ist Ende-zu-Ende-verschlüsselt: Nur du und dein Gegenüber können sie lesen, nicht der Server und nicht wir.

KEINE TELEFONNUMMER, KEINE E-MAIL
Du brauchst kein Konto mit Namen. Krypta erstellt eine anonyme Kennung, Kontakte fügst du per QR-Code oder Kennung hinzu. Fremde können dir nur eine Anfrage schicken, die du annehmen musst.

SPURLOS ZUGESTELLT
Nachrichten werden vom Server gelöscht, sobald dein Kontakt sie empfangen hat. Löschfristen, „nach dem Lesen löschen", „einmal ansehen" und passwortgeschützte Nachrichten geben dir die Kontrolle darüber, wie lange etwas existiert.

ALLES, WAS EIN MESSENGER KÖNNEN MUSS
• Einzel- und Gruppenchats
• Fotos, Videos, Sprachnachrichten und Dateien, verschlüsselt
• Antworten, Reaktionen, Bearbeiten, Suche, Stummschalten, Anpinnen, Archiv
• Mitteilungen zeigen, wer geschrieben hat, nie, was drinsteht

SCHUTZ FÜR DEIN IPHONE
• Optional als Rechner getarnt: Erst dein Geheimcode öffnet die Chats
• Face ID und ein zusätzliches Tresor-Passwort
• Notfallknopf und Löschcode löschen auf Wunsch sofort alles
• Automatisches Löschen, wenn du Krypta eine gewählte Zeit nicht öffnest
• Schutz vor Bildschirmfotos und Aufnahmen

NACHPRÜFBARE SICHERHEIT
X3DH und Double Ratchet, XChaCha20-Poly1305, Argon2id. Sicherheitsnummern und Key Transparency zeigen, ob jemand sich zwischen euch geschaltet hat.

KEINE TRACKER, KEINE WERBUNG
Krypta enthält keine Analyse-Werkzeuge und keine Werbung.

SICHER MITEINANDER
Kontakte und Nachrichten lassen sich direkt im Chat melden und blockieren. Wir prüfen jede Meldung.

Krypta Chat wird von der Connexa GmbH in der Schweiz entwickelt.
Datenschutz: https://connexa-gmbh.ch/krypta/datenschutz
```

### English

- **Name** (30): `Krypta Chat`
- **Subtitle** (30): `Private, encrypted messenger`
- **Keywords** (100): `encrypted,private,secure,chat,end-to-end,calculator,vault,privacy,anonymous,disappearing,messages`
- **Promotional Text** (170): `End-to-end encrypted, no phone number, no trackers. Messages disappear from the server as soon as they are delivered.`
- **What's New:**

```text
Krypta is now a completely new, native iPhone app:
• Group chats, photos, videos, voice messages and files, end-to-end encrypted
• Replies, reactions, editing, search, archive
• Notifications show the sender, never the content
• Report and block contacts and messages
• Emergency button and automatic erase
```

- **Description:**

```text
Krypta Chat is a messenger for everyone who values privacy. Every message is end-to-end encrypted: only you and the person you write to can read it, not the server and not us.

NO PHONE NUMBER, NO EMAIL
You don't need an account with your name. Krypta creates an anonymous ID; you add contacts by QR code or ID. Strangers can only send you a request that you have to accept.

DELIVERED WITHOUT A TRACE
Messages are deleted from the server as soon as your contact has received them. Disappearing messages, delete after reading, view once and password-protected messages let you decide how long something exists.

EVERYTHING A MESSENGER NEEDS
• One-to-one and group chats
• Photos, videos, voice messages and files, encrypted
• Replies, reactions, editing, search, mute, pin, archive
• Notifications show who wrote, never what they wrote

PROTECTION FOR YOUR IPHONE
• Optional calculator disguise: only your secret code opens your chats
• Face ID and an additional vault password
• Emergency button and erase code delete everything instantly if you choose
• Automatic erase if you don't open Krypta for a period you choose
• Protection against screenshots and screen recordings

VERIFIABLE SECURITY
X3DH and Double Ratchet, XChaCha20-Poly1305, Argon2id. Safety numbers and key transparency show whether anyone has come between you.

NO TRACKERS, NO ADS
Krypta contains no analytics tools and no advertising.

SAFE TOGETHER
Report and block contacts and messages right in the chat. We review every report.

Krypta Chat is developed by Connexa GmbH in Switzerland.
Privacy policy: https://connexa-gmbh.ch/krypta/datenschutz
```

### Screenshots

Fertig in `ios-native/build/store-shots/<Variante>/<Sprache>/01…08.jpg`:
iPhone 6,9", 1320×2868, JPEG ohne Transparenz. Sie zeigen Build 114 im
Demo-Modus mit ausgedachten Personen. Die alten Flutter-Bilder müssen ersetzt
werden (Guideline 2.3.3). Neu erzeugen:
`ios-native/Tools/StoreScreenshots/capture.sh`, dann `compose.py`.

- **Variante A (Original, für die Version 5.0.0):** `A/de` in der deutschen,
  `A/en` in der englischen Lokalisierung hochladen, in der Reihenfolge 01–08,
  unter „iPhone 6,9"-Display". Kleinere iPhones skaliert Apple selbst.
- **Variante B (Testvariante):** Rechner-Tarnung zuerst. Erst *nachdem* 5.0.0
  freigegeben ist: App Store Connect → App → Produktseitenoptimierung → Test
  erstellen → 1 Testvariante, 50 % Traffic, Lokalisierungen DE und EN, dort
  `B/de` und `B/en` hochladen. Die Variante geht separat in die Prüfung. Nach
  2–4 Wochen die Variante mit der höheren Conversion als Original übernehmen.

Texte auf den Bildern: nur, was Build 114 wirklich kann, keine Superlative,
keine fremden Marken (2.3.7). „Aus der Schweiz" stimmt (Connexa GmbH, Sirnach).

---

## Stand der Einreichung (04.10.2026, 19:55)

Von Claude in App Store Connect erledigt:
- Version 3.0.0 in 5.0.0 umbenannt, Build 112 durch **114** ersetzt, Exportkonformität beantwortet.
- Texte EN und DE (neue Lokalisierung): Werbetext, Beschreibung, Neues, Keywords, Untertitel, Support-URL.
  Die alten Texte bewarben noch eine „Bitcoin wallet"; sie sind ersetzt.
- Screenshots 6,9" EN und DE (Variante A, 01–08); altes Flutter-Video und Flutter-Bilder gelöscht.
- Datenschutz-URL (EN und DE) von der toten `/privacy-policy` (404) auf `/krypta/datenschutz` geändert;
  Support-URL von `/contact` (404) auf `/support`.
- App-Datenschutz: 6 Datentypen, verknüpft, nur App-Funktionalität, kein Tracking (= PrivacyInfo.xcprivacy).
- Telefon für die Prüfer: `+41 76 412 99 59` (war `+410764129959`).
- Verfügbarkeit: China (Festland) und Frankreich entfernt.
- Antwort an Apple gesendet, **erneut zur Prüfung übermittelt**: Status „Warten auf Prüfung".

## Intern (nicht an Apple)

- [x] Datenschutzseite veröffentlicht (Website-Commit 2f2a4ff, live).
- [ ] **Frankreich zurückholen:** ANSSI-Erklärung für Verschlüsselung einreichen, in App Store
      Connect unter App-Informationen → Dokumentation zur App-Verschlüsselung hochladen, den
      Code von Apple als `ITSEncryptionExportComplianceCode` in den Build, dann Frankreich wieder
      verfügbar machen und „Frankreich: Ja" angeben.
- [ ] **DSA-Händlerstatus prüfen** (App-Informationen → Gesetz über digitale Dienste). Eingetragen
      ist „Nicht-Händler"; für eine GmbH meist falsch. Umstellen verlangt Codes per Telefon/E-Mail.
- [ ] **support@connexa-gmbh.ch täglich lesen.** In den Notes steht „within 24
      hours". Ein gemeldetes Konto sperren: Firebase-Konsole → Projekt `kryptaecc`
      → Authentication → Nutzer mit der gemeldeten Kennung → „Konto deaktivieren".
- [x] Build 114, Notes, App-Datenschutz, Felder, Texte, Screenshots, Antwort, Einreichung.
- [ ] Builds 110, 111, 112 in TestFlight ablaufen lassen („Expire Build").
