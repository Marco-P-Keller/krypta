# App Review: Notes und Antwort an Apple (native App, ab 5.0.0 (113))

Diese Datei ist die **verbindliche Liste aller Funktionen**, die Apple kennen
muss (Guideline 2.3.1). Jede neue oder geänderte Funktion wird hier im selben
Commit nachgetragen, danach wird der Text in App Store Connect →
App-Informationen → „Notes" neu eingefügt (siehe `CLAUDE.md`, „App Review").
Der Text zwischen den Linien geht an Apple; er hat etwa 3.300 Zeichen
(Grenze 4.000).

---

## 1. Notes for Review (App Store Connect → App Review Information → Notes)

```text
Krypta Chat is an end-to-end encrypted messenger (Signal-protocol style: X3DH + Double Ratchet). There is no cryptocurrency, wallet or payment functionality in the app. The wallet that was present in build 112 has been removed completely from the code and the binary as of build 113.

EVERYTHING THE APP DOES (complete list)
- 1:1 and group chats, end-to-end encrypted. Contacts are added by QR code or user ID and must accept a contact request.
- Photos, videos, voice messages and files in chats, encrypted.
- Replies, reactions, editing, search, mute, pin, archive.
- Disappearing messages (per chat or per message), delete after reading, view once, password-protected messages.
- Safety numbers and key transparency to detect key changes.
- Push notifications that show only the sender's name, never the content.
- Screenshot/recording protection for chats.

PRIVACY / SAFETY FEATURES (all optional, all explained in Settings)
- Calculator disguise (optional, offered during setup): the app opens as a working calculator. Typing the user's own secret code followed by "=" opens the chats.
- Delete code (set together with the secret code): typing it followed by "=" on the calculator erases all local data and the account.
- Face ID lock (optional).
- Vault password (optional, Settings): asked after the calculator/Face ID. Five wrong entries erase all data.
- Emergency button (shown inside the app, not on the calculator): pressing and holding it for 0.6 s erases all data. A short tap only shows a hint.
- Auto-delete if not unlocked for a chosen number of days (optional, Settings, off by default).
- "Delete everything" in Settings.
The home-screen name is "Krypta Chat"; the app does not hide its identity.

HOW TO REVIEW
1. On first launch, tap through the welcome screens.
2. At "Disguise as calculator?" you can choose "Continue without disguise" to go straight to the messenger. To test the disguise, choose "Set up disguise" and pick your own secret code (e.g. 1234) and a different delete code (e.g. 9999).
3. With the disguise on, the app opens as a calculator: type your secret code, then "=", to open the chats. Please do NOT type the delete code unless you want to test erasing; it deletes the test account immediately (the app then starts over at setup).
4. Face ID and notifications can be skipped.
5. A second device or account is needed to exchange messages; we are happy to provide a screen recording of a conversation between two devices on request.

No login, no demo account needed: an anonymous account is created on first launch.
```

---

## 2. Antwort auf die Ablehnung (Resolution Center, auf Apples Nachricht antworten)

```text
Hello App Review team,

thank you for the review and for pointing this out.

We have removed the cryptocurrency wallet functionality from Krypta Chat completely. Build 113 (version 5.0.0) no longer contains any wallet, cryptocurrency or payment code, user interface, strings or network connections to blockchain services. We have also added an automated check to our build process that fails any release build containing such functionality, so this cannot happen again.

The App Review notes now list every feature of the app, including the optional calculator disguise and the optional safety features (delete code, vault password, emergency button, auto-delete), with step-by-step instructions for reviewing them.

We apologize for the oversight and have resubmitted build 113 for review.

Best regards
Marco Keller
```

---

## Intern (nicht an Apple)

- [ ] In App Store Connect bei Version 5.0.0 den Build 112 durch **113** ersetzen.
- [ ] Notes (Abschnitt 1) einfügen, die Antwort (Abschnitt 2) im Resolution Center senden, dann erneut einreichen.
- [ ] Öffentliche Beschreibung prüfen: kein Wort zu Bitcoin, Wallet oder Zahlungen; Screenshots ohne Wallet-Symbol; die Rechner-Tarnung und das Löschen im Notfall offen benennen.
- [ ] Builds 110, 111 und 112 in TestFlight ablaufen lassen („Expire Build"), damit sie nie versehentlich eingereicht oder an externe Tester verteilt werden.
- [ ] Datenschutzangaben (App Privacy) prüfen: Es gibt keine Finanzdaten mehr.
