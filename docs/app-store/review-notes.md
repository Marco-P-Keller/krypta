# App Review: alles für App Store Connect (5.0.0 (116), ohne Wallet)

Diese Datei ist die **verbindliche Liste aller Funktionen**, die Apple kennen
muss (Guideline 2.3.1), und die Quelle für alle Angaben in App Store Connect.
Jede neue oder geänderte Funktion wird hier im selben Commit nachgetragen,
danach werden die Texte in App Store Connect neu eingefügt (siehe `CLAUDE.md`,
„App Review").

---

## 1. Notes for Review

App Store Connect → App → 5.0.0 → App Review Information → Notes.
3.907 Zeichen, die Grenze liegt bei 4.000.

```text
Krypta Chat is an end-to-end encrypted messenger (X3DH + Double Ratchet) by Connexa GmbH, Switzerland. It contains no cryptocurrency, wallet or payment functionality; the wallet found in build 112 has been removed completely from code and binary.

CHANGES SINCE THE REVIEW OF BUILD 115 (Guideline 2.3.1(a))
We investigated again and found two things on our side that may explain your finding:
1. An old TestFlight build from before the removal, 5.0.0 (111), was still available to an external TestFlight group via a public link. We have disabled the public link and expired both builds that contained the wallet, 5.0.0 (111) and 5.0.0 (112). No build with wallet functionality is available anywhere anymore.
2. Build 115 still contained eleven unused localized labels left over from the removed wallet screens (e.g. "Words", "Recipient", "Network"). They were not reachable in the app; we have removed them in build 116. Build 116 contains no cryptocurrency, wallet or payment code, strings, assets or network connections. Our automated release check scans source and binary.
If you still see wallet functionality in build 116, please tell us the screen or steps where it appears, and we will remove it immediately.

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
- Deleting the app from the device also erases the account: after a reinstall the app starts with setup again.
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

Zweite Antwort zur Ablehnung von 115 (2.3.1(a), Prüfung vom 16.10.2026), vom User
freigegeben. Die Übermittlung von 115 war schon „Entfernt“ (ohne Antworten-Knopf),
deshalb steht der Inhalt als „CHANGES SINCE THE REVIEW OF BUILD 115“ oben in den
Notes (Abschnitt 1). Ursprünglicher Wortlaut:

```text
Hello App Review team,

thank you for the follow-up. We investigated again and found two things on our side that may explain your finding:

1. An old TestFlight build from before the removal, 5.0.0 (111), was still available to an external TestFlight group via a public link. We have disabled the public link and expired both builds that contained the wallet, 5.0.0 (111) and 5.0.0 (112). No build with wallet functionality is available anywhere anymore.

2. Build 115 still contained eleven unused localized labels left over from the removed wallet screens (e.g. "Words", "Recipient", "Network"). They were not reachable in the app; we have removed them in build 116. Build 116 contains no cryptocurrency, wallet or payment code, strings, assets or network connections. Our automated release check scans source and binary.

All features of the app are listed in the Notes for Review. If you still see wallet functionality in build 116, please tell us the screen or steps where it appears, and we will remove it immediately.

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

Stand 05.10.2026 (ASO): Name und Untertitel tragen jetzt Suchbegriffe, die
offengelegte Rechner-Tarnung steht vorn (danach suchten die Nutzer von 2.0.0:
„Calculator, secret chat …“). Keine Wörter doppelt über Name, Untertitel und
Keywords, keine Leerzeichen nach Kommas. Bewusst weggelassen: „hidden“/„versteckt“
(nach der Ablehnung 2.3.1 keine Missverständnisse) und fremde Marken.

### Deutsch

- **Name** (26/30): `Krypta: Sicherer Messenger`
- **Untertitel** (24/30): `Geheimer Chat im Rechner`
- **Keywords** (99/100): `verschlüsselt,privat,anonym,taschenrechner,tresor,e2e,datenschutz,nachrichten,sicher,geheim,tarnung`
- **Werbetext** (162/170): `Ende-zu-Ende-verschlüsselt, ohne Telefonnummer, ohne Tracker, ohne Werbung. Auf Wunsch als funktionierender Rechner getarnt: Nur dein Geheimcode öffnet die Chats.`
- **Neu in dieser Version:**

```text
Krypta ist jetzt eine komplett neue, native iPhone-App:
• Gruppenchats, Fotos, Videos, Sprachnachrichten und Dateien, Ende-zu-Ende-verschlüsselt
• Optionale Rechner-Tarnung mit eigenem Geheimcode und Löschcode
• Antworten, Reaktionen, Bearbeiten, Suche, Archiv
• Mitteilungen mit Absender, aber nie mit Inhalt
• Kontakte und Nachrichten melden und blockieren
• Notfallknopf und automatisches Löschen
```

- **Beschreibung:**

```text
Krypta Chat ist ein privater Messenger mit Ende-zu-Ende-Verschlüsselung. Ohne Telefonnummer, ohne E-Mail, ohne Tracker, ohne Werbung. Auf Wunsch öffnet sich Krypta als voll funktionierender Rechner, und erst dein Geheimcode öffnet die Chats.

EIN RECHNER MIT GEHEIMNIS (OPTIONAL)
Bei der Einrichtung kannst du Krypta als Rechner tarnen, der wirklich rechnet. Dein eigener Geheimcode und dann „=" öffnen deine Chats. Ein separater Löschcode löscht im Ernstfall sofort alles.

KEINE TELEFONNUMMER, KEINE E-MAIL
Du brauchst kein Konto mit Namen. Krypta erstellt eine anonyme Kennung, Kontakte fügst du per QR-Code oder Kennung hinzu. Fremde können dir nur eine Anfrage schicken, die du annehmen musst.

SPURLOS ZUGESTELLT
Jede Nachricht ist Ende-zu-Ende-verschlüsselt: Nur du und dein Gegenüber können sie lesen, nicht der Server und nicht wir. Nachrichten werden vom Server gelöscht, sobald dein Kontakt sie empfangen hat. Löschfristen, „nach dem Lesen löschen", „einmal ansehen" und passwortgeschützte Nachrichten geben dir die Kontrolle darüber, wie lange etwas existiert.

ALLES, WAS EIN MESSENGER KÖNNEN MUSS
• Einzel- und Gruppenchats
• Fotos, Videos, Sprachnachrichten und Dateien, verschlüsselt
• Antworten, Reaktionen, Bearbeiten, Suche, Stummschalten, Anpinnen, Archiv
• Mitteilungen zeigen, wer geschrieben hat, nie, was drinsteht

SCHUTZ FÜR DEIN IPHONE
• Face ID und ein zusätzliches Tresor-Passwort
• Der Notfallknopf löscht auf Wunsch sofort alles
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

### English (USA, Primärsprache)

- **Name** (29/30): `Krypta Chat: Secure Messenger`
- **Untertitel** (27/30): `Secret chat in a calculator`
- **Keywords** (99/100): `encrypted,private,anonymous,vault,e2e,disappearing,message,privacy,discreet,lock,incognito,passcode`
- **Werbetext** (158/170): `End-to-end encrypted chats with no phone number, no trackers and no ads. Optionally disguised as a working calculator: only your secret code opens your chats.`
- **Neu in dieser Version:**

```text
Krypta is now a completely new, native iPhone app:
• Group chats, photos, videos, voice messages and files, end-to-end encrypted
• Optional calculator disguise with your own secret code and erase code
• Replies, reactions, editing, search, archive
• Notifications show the sender, never the content
• Report and block contacts and messages
• Emergency button and automatic erase
```

- **Beschreibung:**

```text
Krypta Chat is a private messenger with end-to-end encryption. No phone number, no email, no trackers, no ads. If you like, Krypta opens as a fully working calculator, and only your secret code opens your chats.

A CALCULATOR WITH A SECRET (OPTIONAL)
During setup you can disguise Krypta as a calculator that really calculates. Your own secret code followed by "=" opens your chats. A separate erase code deletes everything instantly if you ever need it.

NO PHONE NUMBER, NO EMAIL
You don't need an account with your name. Krypta creates an anonymous ID; you add contacts by QR code or ID. Strangers can only send you a request that you have to accept.

DELIVERED WITHOUT A TRACE
Every message is end-to-end encrypted: only you and the person you write to can read it, not the server and not us. Messages are deleted from the server as soon as your contact has received them. Disappearing messages, delete after reading, view once and password-protected messages let you decide how long something exists.

EVERYTHING A MESSENGER NEEDS
• One-to-one and group chats
• Photos, videos, voice messages and files, encrypted
• Replies, reactions, editing, search, mute, pin, archive
• Notifications show who wrote, never what they wrote

PROTECTION FOR YOUR IPHONE
• Face ID and an additional vault password
• Emergency button deletes everything instantly if you choose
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

### Weitere Sprachen (seit 05.10.2026 in App Store Connect)

Die App ist komplett in FR, IT, ES, NL und PT übersetzt; die Produktseite jetzt auch.
Je Sprache: in App-Informationen Name und Untertitel, unter App-Datenschutz die Datenschutz-URL,
in der Version Werbetext, Beschreibung, Neues, Keywords und Support-URL
`https://connexa-gmbh.ch/support`. Ohne eigene Screenshots zeigt Apple die englischen.

#### Französisch (fr-FR)

- **Name** (28/30): `Krypta : messagerie chiffrée`
- **Untertitel** (30/30): `Chat secret, mode calculatrice`
- **Keywords** (100/100): `chiffré,privé,anonyme,confidentiel,coffre,e2e,message,discret,secret,chiffrement,sécurité,vie privée`
- **Werbetext** (166/170): `Chiffré de bout en bout, sans numéro de téléphone, sans traqueurs ni publicité. En option, Krypta se déguise en calculatrice : seul votre code secret ouvre vos chats.`
- **Neu in dieser Version:**

```text
Krypta est désormais une toute nouvelle app iPhone native :
• Chats de groupe, photos, vidéos, messages vocaux et fichiers, chiffrés de bout en bout
• Déguisement en calculatrice en option, avec votre code secret et un code d'effacement
• Réponses, réactions, modification, recherche, archives
• Les notifications montrent l'expéditeur, jamais le contenu
• Signaler et bloquer des contacts et des messages
• Bouton d'urgence et effacement automatique
```

- **Beschreibung:**

```text
Krypta Chat est une messagerie privée chiffrée de bout en bout. Sans numéro de téléphone, sans e-mail, sans traqueurs, sans publicité. Si vous le souhaitez, Krypta s'ouvre comme une calculatrice parfaitement fonctionnelle, et seul votre code secret ouvre vos chats.

UNE CALCULATRICE QUI CACHE UN SECRET (EN OPTION)
Lors de la configuration, vous pouvez déguiser Krypta en calculatrice qui calcule vraiment. Votre propre code secret suivi de « = » ouvre vos chats. Un code d'effacement distinct supprime tout immédiatement en cas de besoin.

NI NUMÉRO DE TÉLÉPHONE, NI E-MAIL
Pas besoin de compte à votre nom. Krypta crée un identifiant anonyme ; vous ajoutez vos contacts par code QR ou par identifiant. Les inconnus peuvent seulement vous envoyer une demande, que vous devez accepter.

LIVRÉ SANS LAISSER DE TRACE
Chaque message est chiffré de bout en bout : seuls vous et votre interlocuteur pouvez le lire, ni le serveur ni nous. Les messages sont supprimés du serveur dès que votre contact les a reçus. Messages éphémères, suppression après lecture, affichage unique et messages protégés par mot de passe : vous décidez combien de temps un message existe.

TOUT CE QU'UNE MESSAGERIE DOIT SAVOIR FAIRE
• Chats individuels et de groupe
• Photos, vidéos, messages vocaux et fichiers, chiffrés
• Réponses, réactions, modification, recherche, sourdine, épingler, archives
• Les notifications indiquent qui a écrit, jamais ce qui a été écrit

PROTECTION POUR VOTRE IPHONE
• Face ID et un mot de passe de coffre supplémentaire
• Le bouton d'urgence efface tout immédiatement si vous le souhaitez
• Effacement automatique si vous n'ouvrez pas Krypta pendant une durée choisie
• Protection contre les captures et les enregistrements d'écran

UNE SÉCURITÉ VÉRIFIABLE
X3DH et Double Ratchet, XChaCha20-Poly1305, Argon2id. Les numéros de sécurité et la transparence des clés montrent si quelqu'un s'est interposé entre vous.

NI TRAQUEURS, NI PUBLICITÉ
Krypta ne contient aucun outil d'analyse et aucune publicité.

EN SÉCURITÉ ENSEMBLE
Signalez et bloquez des contacts et des messages directement dans le chat. Nous examinons chaque signalement.

Krypta Chat est développée par Connexa GmbH en Suisse.
Politique de confidentialité : https://connexa-gmbh.ch/krypta/datenschutz
```

#### Italienisch

- **Name** (26/30): `Krypta: chat crittografata`
- **Untertitel** (28/30): `Chat segreta in calcolatrice`
- **Keywords** (92/100): `crittografato,privato,anonimo,cassaforte,e2e,messaggi,privacy,segreto,crittografia,sicurezza`
- **Werbetext** (165/170): `Crittografia end-to-end, senza numero di telefono, senza tracker né pubblicità. Se vuoi, Krypta si traveste da calcolatrice: solo il tuo codice segreto apre le chat.`
- **Neu in dieser Version:**

```text
Krypta è ora un'app per iPhone completamente nuova e nativa:
• Chat di gruppo, foto, video, messaggi vocali e file, con crittografia end-to-end
• Travestimento da calcolatrice facoltativo, con il tuo codice segreto e un codice di cancellazione
• Risposte, reazioni, modifica, ricerca, archivio
• Le notifiche mostrano il mittente, mai il contenuto
• Segnala e blocca contatti e messaggi
• Pulsante di emergenza e cancellazione automatica
```

- **Beschreibung:**

```text
Krypta Chat è un messenger privato con crittografia end-to-end. Senza numero di telefono, senza e-mail, senza tracker, senza pubblicità. Se vuoi, Krypta si apre come una calcolatrice perfettamente funzionante e solo il tuo codice segreto apre le tue chat.

UNA CALCOLATRICE CON UN SEGRETO (FACOLTATIVO)
Durante la configurazione puoi travestire Krypta da calcolatrice che calcola davvero. Il tuo codice segreto seguito da "=" apre le chat. Un codice di cancellazione separato elimina subito tutto, se mai ne avessi bisogno.

NESSUN NUMERO DI TELEFONO, NESSUNA E-MAIL
Non ti serve un account con il tuo nome. Krypta crea un ID anonimo; aggiungi i contatti tramite codice QR o ID. Gli sconosciuti possono solo inviarti una richiesta, che devi accettare.

CONSEGNATO SENZA LASCIARE TRACCE
Ogni messaggio è crittografato end-to-end: solo tu e il tuo interlocutore potete leggerlo, non il server e non noi. I messaggi vengono eliminati dal server non appena il tuo contatto li ha ricevuti. Messaggi a tempo, eliminazione dopo la lettura, visualizzazione singola e messaggi protetti da password: decidi tu quanto a lungo esiste qualcosa.

TUTTO CIÒ CHE SERVE A UN MESSENGER
• Chat singole e di gruppo
• Foto, video, messaggi vocali e file, crittografati
• Risposte, reazioni, modifica, ricerca, silenzia, fissa in alto, archivio
• Le notifiche mostrano chi ha scritto, mai cosa ha scritto

PROTEZIONE PER IL TUO IPHONE
• Face ID e una password aggiuntiva per la cassaforte
• Il pulsante di emergenza elimina subito tutto, se lo desideri
• Cancellazione automatica se non apri Krypta per un periodo da te scelto
• Protezione da screenshot e registrazioni dello schermo

SICUREZZA VERIFICABILE
X3DH e Double Ratchet, XChaCha20-Poly1305, Argon2id. I numeri di sicurezza e la key transparency mostrano se qualcuno si è inserito tra voi.

NESSUN TRACKER, NESSUNA PUBBLICITÀ
Krypta non contiene strumenti di analisi né pubblicità.

SICURI INSIEME
Segnala e blocca contatti e messaggi direttamente nella chat. Esaminiamo ogni segnalazione.

Krypta Chat è sviluppato da Connexa GmbH in Svizzera.
Informativa sulla privacy: https://connexa-gmbh.ch/krypta/datenschutz
```

#### Spanisch (Spanien)

- **Name** (26/30): `Krypta: mensajería cifrada`
- **Untertitel** (27/30): `Chat secreto en calculadora`
- **Keywords** (98/100): `cifrado,encriptado,privado,anónimo,bóveda,e2e,mensajes,privacidad,discreto,seguro,mensajero,código`
- **Werbetext** (165/170): `Cifrado de extremo a extremo, sin número de teléfono, sin rastreadores ni publicidad. Krypta puede disfrazarse de calculadora: solo tu código secreto abre tus chats.`
- **Neu in dieser Version:**

```text
Krypta es ahora una app para iPhone completamente nueva y nativa:
• Chats de grupo, fotos, vídeos, mensajes de voz y archivos, con cifrado de extremo a extremo
• Disfraz de calculadora opcional, con tu propio código secreto y un código de borrado
• Respuestas, reacciones, edición, búsqueda, archivo
• Las notificaciones muestran el remitente, nunca el contenido
• Denunciar y bloquear contactos y mensajes
• Botón de emergencia y borrado automático
```

- **Beschreibung:**

```text
Krypta Chat es una app de mensajería privada con cifrado de extremo a extremo. Sin número de teléfono, sin correo electrónico, sin rastreadores, sin publicidad. Si quieres, Krypta se abre como una calculadora totalmente funcional y solo tu código secreto abre tus chats.

UNA CALCULADORA CON UN SECRETO (OPCIONAL)
Durante la configuración puedes disfrazar Krypta de calculadora que calcula de verdad. Tu propio código secreto seguido de "=" abre tus chats. Un código de borrado aparte lo elimina todo al instante si alguna vez lo necesitas.

SIN NÚMERO DE TELÉFONO, SIN CORREO
No necesitas una cuenta con tu nombre. Krypta crea un ID anónimo; añades contactos mediante código QR o ID. Los desconocidos solo pueden enviarte una solicitud que tienes que aceptar.

ENTREGADO SIN DEJAR RASTRO
Cada mensaje está cifrado de extremo a extremo: solo tú y la persona a la que escribes podéis leerlo, ni el servidor ni nosotros. Los mensajes se eliminan del servidor en cuanto tu contacto los ha recibido. Mensajes temporales, borrar tras leer, ver una vez y mensajes protegidos con contraseña te permiten decidir cuánto tiempo existe algo.

TODO LO QUE NECESITA UNA APP DE MENSAJERÍA
• Chats individuales y de grupo
• Fotos, vídeos, mensajes de voz y archivos, cifrados
• Respuestas, reacciones, edición, búsqueda, silenciar, fijar, archivo
• Las notificaciones muestran quién escribió, nunca qué escribió

PROTECCIÓN PARA TU IPHONE
• Face ID y una contraseña adicional para la bóveda
• El botón de emergencia lo borra todo al instante si así lo decides
• Borrado automático si no abres Krypta durante el tiempo que elijas
• Protección contra capturas y grabaciones de pantalla

SEGURIDAD VERIFICABLE
X3DH y Double Ratchet, XChaCha20-Poly1305, Argon2id. Los números de seguridad y la transparencia de claves muestran si alguien se ha interpuesto entre vosotros.

SIN RASTREADORES, SIN PUBLICIDAD
Krypta no contiene herramientas de análisis ni publicidad.

SEGUROS JUNTOS
Denuncia y bloquea contactos y mensajes directamente en el chat. Revisamos cada denuncia.

Krypta Chat está desarrollada por Connexa GmbH en Suiza.
Política de privacidad: https://connexa-gmbh.ch/krypta/datenschutz
```

#### Spanisch (Mexiko), wird auch im US-Store durchsucht

Wie Spanien, aber „videos“, „agregas“, „pueden“, „entre ustedes“.

- **Name** (26/30): `Krypta: mensajería cifrada`
- **Untertitel** (27/30): `Chat secreto en calculadora`
- **Keywords** (98/100): `cifrado,encriptado,privado,anónimo,bóveda,e2e,mensajes,privacidad,discreto,seguro,mensajero,código`
- **Werbetext** (165/170): `Cifrado de extremo a extremo, sin número de teléfono, sin rastreadores ni publicidad. Krypta puede disfrazarse de calculadora: solo tu código secreto abre tus chats.`
- **Neu in dieser Version** und **Beschreibung:** wie Spanien mit den genannten Änderungen.

#### Niederländisch

- **Name** (25/30): `Krypta: versleutelde chat`
- **Untertitel** (28/30): `Geheime chat in rekenmachine`
- **Keywords** (92/100): `versleuteld,privé,anoniem,kluis,e2e,berichten,privacy,beveiligd,geheim,chatten,versleuteling`
- **Werbetext** (162/170): `End-to-end versleuteld, zonder telefoonnummer, zonder trackers en zonder advertenties. Desgewenst vermomd als rekenmachine: alleen je geheime code opent je chats.`
- **Neu in dieser Version:**

```text
Krypta is nu een volledig nieuwe, native iPhone-app:
• Groepschats, foto's, video's, spraakberichten en bestanden, end-to-end versleuteld
• Optionele rekenmachine-vermomming met je eigen geheime code en wiscode
• Antwoorden, reacties, bewerken, zoeken, archief
• Meldingen tonen de afzender, nooit de inhoud
• Contacten en berichten melden en blokkeren
• Noodknop en automatisch wissen
```

- **Beschreibung:**

```text
Krypta Chat is een privé-messenger met end-to-end versleuteling. Zonder telefoonnummer, zonder e-mail, zonder trackers, zonder advertenties. Als je wilt, opent Krypta als een volledig werkende rekenmachine en opent alleen je geheime code je chats.

EEN REKENMACHINE MET EEN GEHEIM (OPTIONEEL)
Tijdens het instellen kun je Krypta vermommen als rekenmachine die echt rekent. Je eigen geheime code gevolgd door "=" opent je chats. Een aparte wiscode verwijdert alles direct als dat ooit nodig is.

GEEN TELEFOONNUMMER, GEEN E-MAIL
Je hebt geen account op je naam nodig. Krypta maakt een anonieme ID aan; contacten voeg je toe via QR-code of ID. Onbekenden kunnen je alleen een verzoek sturen dat je moet accepteren.

SPOORLOOS BEZORGD
Elk bericht is end-to-end versleuteld: alleen jij en degene aan wie je schrijft kunnen het lezen, niet de server en niet wij. Berichten worden van de server verwijderd zodra je contact ze heeft ontvangen. Verdwijnende berichten, wissen na lezen, één keer bekijken en met wachtwoord beveiligde berichten laten je bepalen hoe lang iets bestaat.

ALLES WAT EEN MESSENGER MOET KUNNEN
• Een-op-een- en groepschats
• Foto's, video's, spraakberichten en bestanden, versleuteld
• Antwoorden, reacties, bewerken, zoeken, dempen, vastzetten, archief
• Meldingen tonen wie er schreef, nooit wat er staat

BESCHERMING VOOR JE IPHONE
• Face ID en een extra kluiswachtwoord
• De noodknop wist desgewenst direct alles
• Automatisch wissen als je Krypta een gekozen periode niet opent
• Bescherming tegen schermafbeeldingen en schermopnames

CONTROLEERBARE VEILIGHEID
X3DH en Double Ratchet, XChaCha20-Poly1305, Argon2id. Veiligheidsnummers en key transparency laten zien of iemand zich tussen jullie heeft geplaatst.

GEEN TRACKERS, GEEN ADVERTENTIES
Krypta bevat geen analysetools en geen advertenties.

SAMEN VEILIG
Meld en blokkeer contacten en berichten direct in de chat. We bekijken elke melding.

Krypta Chat wordt ontwikkeld door Connexa GmbH in Zwitserland.
Privacybeleid: https://connexa-gmbh.ch/krypta/datenschutz
```

#### Portugiesisch (Brasilien)

- **Name** (26/30): `Krypta: chat criptografado`
- **Untertitel** (27/30): `Chat secreto na calculadora`
- **Keywords** (95/100): `mensageiro,privado,anônimo,cofre,e2e,mensagens,privacidade,discreto,conversa,senha,criptografia`
- **Werbetext** (167/170): `Criptografia de ponta a ponta, sem número de telefone, sem rastreadores e sem anúncios. O Krypta pode se disfarçar de calculadora: só seu código secreto abre os chats.`
- **Neu in dieser Version:**

```text
O Krypta agora é um app para iPhone totalmente novo e nativo:
• Chats em grupo, fotos, vídeos, mensagens de voz e arquivos, com criptografia de ponta a ponta
• Disfarce de calculadora opcional, com seu próprio código secreto e um código de apagamento
• Respostas, reações, edição, busca, arquivo
• As notificações mostram o remetente, nunca o conteúdo
• Denunciar e bloquear contatos e mensagens
• Botão de emergência e apagamento automático
```

- **Beschreibung:**

```text
O Krypta Chat é um mensageiro privado com criptografia de ponta a ponta. Sem número de telefone, sem e-mail, sem rastreadores, sem anúncios. Se quiser, o Krypta abre como uma calculadora totalmente funcional, e só o seu código secreto abre seus chats.

UMA CALCULADORA COM UM SEGREDO (OPCIONAL)
Durante a configuração, você pode disfarçar o Krypta de calculadora que calcula de verdade. Seu próprio código secreto seguido de "=" abre seus chats. Um código de apagamento separado apaga tudo na hora, se você precisar.

SEM NÚMERO DE TELEFONE, SEM E-MAIL
Você não precisa de uma conta com seu nome. O Krypta cria um ID anônimo; você adiciona contatos por código QR ou ID. Desconhecidos só podem enviar uma solicitação, que você precisa aceitar.

ENTREGUE SEM DEIXAR RASTROS
Cada mensagem tem criptografia de ponta a ponta: só você e a pessoa com quem conversa podem lê-la, nem o servidor nem nós. As mensagens são apagadas do servidor assim que seu contato as recebe. Mensagens temporárias, apagar após a leitura, visualização única e mensagens protegidas por senha deixam você decidir por quanto tempo algo existe.

TUDO O QUE UM MENSAGEIRO PRECISA
• Chats individuais e em grupo
• Fotos, vídeos, mensagens de voz e arquivos, criptografados
• Respostas, reações, edição, busca, silenciar, fixar, arquivo
• As notificações mostram quem escreveu, nunca o que escreveu

PROTEÇÃO PARA O SEU IPHONE
• Face ID e uma senha adicional para o cofre
• O botão de emergência apaga tudo na hora, se você quiser
• Apagamento automático se você não abrir o Krypta por um período que escolher
• Proteção contra capturas e gravações de tela

SEGURANÇA VERIFICÁVEL
X3DH e Double Ratchet, XChaCha20-Poly1305, Argon2id. Números de segurança e transparência de chaves mostram se alguém se colocou entre vocês.

SEM RASTREADORES, SEM ANÚNCIOS
O Krypta não contém ferramentas de análise nem anúncios.

SEGUROS JUNTOS
Denuncie e bloqueie contatos e mensagens direto no chat. Analisamos cada denúncia.

O Krypta Chat é desenvolvido pela Connexa GmbH na Suíça.
Política de privacidade: https://connexa-gmbh.ch/krypta/datenschutz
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

## Nachtrag 05.10.2026, 11:45

Während „Warten auf Prüfung“ (Einreichung bleibt bestehen) geändert, EN und DE:
Name, Untertitel, Werbetext, Beschreibung, Neues, Keywords (Texte oben in Abschnitt 5).
Nach dem Neuladen geprüft. Weitere Sprachen siehe „Weitere Sprachen“.
Copyright von „Connexa GmbH / Masciali Technologies“ auf `2026 Connexa GmbH` geändert.

## Neu eingereicht 05.10.2026, 13:35

Einreichung vom 04.10. auf Wunsch des Users abgebrochen, FR, IT, ES (Spanien),
ES (Mexiko), NL und PT (Brasilien) als Lokalisierungen angelegt (Name, Untertitel,
Datenschutz-URL, Werbetext, Beschreibung, Neues, Keywords, Support-URL) und
5.0.0 (114) erneut zur Prüfung übermittelt: Status „Warten auf Prüfung“.
App-Review-Sperre vorher grün (Quelltext + `Krypta-114.xcarchive`).
Namen der Form „Krypta Chat: …“ lehnt Apple in den neuen Sprachen als „bereits
verwendet“ ab, deshalb dort „Krypta: …“. Bei neuen Lokalisierungen nach jedem
Speichern die Seite neu laden, sonst legt App Store Connect die vorige noch einmal an
und meldet einen Namenskonflikt.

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
- [x] Builds 111 und 112 in TestFlight ungültig gemacht (16.10.2026); 110 wurde nie hochgeladen.

## Nachtrag 08.10.2026, 15:50: 5.0.0 (115) eingereicht

- Build 115: Codes mit führender 0 im Rechner, Neuinstallation beginnt mit der
  Einrichtung (Commit cf514ab). Guard für Quelltext und Archiv grün.
- Notes in App Store Connect um die Zeile „Deleting the app from the device also
  erases the account …“ ergänzt (= Abschnitt 1).
- **Exportkonformität 115:** „Standardmäßige Verschlüsselungsalgorithmen statt oder
  zusätzlich zu der im Betriebssystem“, Frankreich: Nein. Grund: KryptaCore bringt
  libsodium mit (XChaCha20-Poly1305, Argon2id). Bei 114 stand noch „keinen der
  genannten“ (`usesNonExemptEncryption = false`), das passte nicht zum Build.
  Für künftige Builds `ITSAppUsesNonExemptEncryption` passend in die Info.plist
  aufnehmen, dann entfällt die Frage.
- Build 114 aus der Version entfernt, 115 gewählt, zur Prüfung übermittelt
  (Status „Bereit zur Prüfung“ / „Warten auf Prüfung“).
- Trinkgeld (StoreKit) kommt erst mit 5.0.1, nach Freigabe von 5.0.0.

## Nachtrag 16.10.2026: 115 erneut abgelehnt, 5.0.0 (116)

Apple hat 115 am 16.10.2026 wieder nach 2.3.1(a) abgelehnt („cryptocurrency
wallet functionality“, Extended Review, Warnung vor Entfernung aus dem Developer
Program). Der Guard war für 115 grün. Gefunden:

- **TestFlight:** Die externe Gruppe „Krypta Test Version 001“ verteilte über
  einen öffentlichen Link noch Build **111 mit Wallet** (ein anonymer Tester
  hatte ihn installiert); 112 war intern noch aktiv. Öffentlicher Link
  deaktiviert, 111 und 112 ungültig gemacht. Die externe Gruppe hat jetzt keinen
  Build; neue Builds dort nur nach Beta-Review und ohne öffentlichen Link.
- **Binary:** 11 ungenutzte Übersetzungen aus den Wallet-Commits (8285c6b,
  7e44fc6) lagen in 7 Sprachen noch im Bundle: „Bestätigt“, „Empfangen“,
  „Empfänger“, „Netz“, „Offen“, „Prüfen“, „Schutz“, „Teilen“, „Wörter“, „Zeit“,
  „Übernommen“. Entfernt in Build 116.
- Store-Texte, Screenshots, Website und Assets enthielten nichts davon.
- 16.10.2026, 18:52: Build 116 verarbeitet, Exportkonformität wie 115 (Standard-
  Algorithmen, Frankreich: Nein), 115 aus der Version entfernt, 116 gewählt,
  Notes mit „CHANGES SINCE THE REVIEW OF BUILD 115“ gespeichert und **zur
  Prüfung übermittelt** (Status „Warten auf Prüfung“). Guard vorher grün.
- Offen: Copyright in App Store Connect steht wieder auf „2026 Connexa GmbH /
  Masciali Technologies“ (Abschnitt 4 sagt `2026 Connexa GmbH`); nicht geändert.
