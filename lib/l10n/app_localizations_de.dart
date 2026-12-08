// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appName => 'Krypta Chat';

  @override
  String get calculator => 'Taschenrechner';

  @override
  String get messenger => 'Messenger';

  @override
  String get settings => 'Einstellungen';

  @override
  String get chats => 'Chats';

  @override
  String get contacts => 'Kontakte';

  @override
  String get setupTitle => 'Willkommen bei Krypta Chat';

  @override
  String get setupSubtitle => 'Richte deine Geheimcodes ein, um zu starten';

  @override
  String get secretCodeLabel => 'Geheimcode';

  @override
  String get secretCodeHint => 'Code der den Messenger öffnet';

  @override
  String get deleteCodeLabel => 'Löschcode';

  @override
  String get deleteCodeHint => 'Code der sofort alle Daten löscht';

  @override
  String get setupComplete => 'Einrichtung abgeschlossen';

  @override
  String get setupContinue => 'Weiter';

  @override
  String get setupCodesInfo =>
      'Alle Codes müssen unterschiedlich und mindestens 4 Ziffern lang sein';

  @override
  String get back => 'Zurück';

  @override
  String get next => 'Weiter';

  @override
  String get newChat => 'Neuer Chat';

  @override
  String get typeMessage => 'Nachricht eingeben...';

  @override
  String get send => 'Senden';

  @override
  String get delivered => 'Zugestellt';

  @override
  String get sent => 'Gesendet';

  @override
  String get read => 'Gelesen';

  @override
  String get typing => 'tippt...';

  @override
  String get selfDestructTimer => 'Selbstzerstörungs-Timer';

  @override
  String get seconds30 => '30 Sekunden';

  @override
  String get minutes5 => '5 Minuten';

  @override
  String get hour1 => '1 Stunde';

  @override
  String get day1 => '1 Tag';

  @override
  String get week1 => '1 Woche';

  @override
  String get off => 'Aus';

  @override
  String get emergencyDelete => 'Notfall-Löschung';

  @override
  String get emergencyDeleteDescription =>
      'Sofort alle Daten, Schlüssel löschen und abmelden';

  @override
  String get allDataDeleted => 'Alle Daten wurden gelöscht';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get securitySettings => 'Sicherheit';

  @override
  String get changeSecretCode => 'Geheimcode ändern';

  @override
  String get changeDeleteCode => 'Löschcode ändern';

  @override
  String get biometricUnlock => 'Biometrische Entsperrung';

  @override
  String get biometricDescription =>
      'Face ID oder Fingerabdruck nach Codeeingabe verlangen';

  @override
  String get autoDeleteMessages => 'Nachrichten automatisch löschen';

  @override
  String get accountSection => 'Konto';

  @override
  String get privacySection => 'Datenschutz';

  @override
  String get dangerZone => 'Gefahrenzone';

  @override
  String get deleteAccount => 'Konto & Daten löschen';

  @override
  String get about => 'Über Krypta Chat';

  @override
  String version(String version) {
    return 'Version $version';
  }

  @override
  String get noChats => 'Noch keine Unterhaltungen';

  @override
  String get noChatsSubtitle =>
      'Starte einen neuen Chat für sichere Nachrichten';

  @override
  String get encryptionInfo => 'Nachrichten sind Ende-zu-Ende-verschlüsselt';

  @override
  String get anonymousUser => 'Anonymer Benutzer';

  @override
  String get userIdLabel => 'Deine ID';

  @override
  String get userIdCopied => 'Benutzer-ID kopiert';

  @override
  String get addContactById => 'Kontakt per ID hinzufügen';

  @override
  String get contactIdHint => 'Kontakt-ID eingeben';

  @override
  String get addContact => 'Kontakt hinzufügen';

  @override
  String get cannotAddYourself => 'Du kannst dich nicht selbst hinzufügen';

  @override
  String get userNotFound => 'Benutzer nicht gefunden';

  @override
  String get myQrCode => 'Mein QR-Code';

  @override
  String get scanQrCode => 'QR-Code scannen';

  @override
  String get scanQr => 'QR scannen';

  @override
  String get qrScanHint => 'Richte die Kamera auf einen Krypta QR-Code';

  @override
  String get qrShareHint =>
      'Andere können diesen QR-Code scannen, um dich als Kontakt hinzuzufügen.';

  @override
  String get yourQrCode => 'Dein QR-Code';

  @override
  String get idCopied => 'ID kopiert';

  @override
  String get qrWebUnavailable =>
      'QR-Scan ist im Web nicht verfügbar.\nVerwende ein Mobilgerät zum Scannen.';

  @override
  String get thatsYourOwnId => 'Das ist deine eigene ID';

  @override
  String get renameChat => 'Chat umbenennen';

  @override
  String get chatName => 'Chatname';

  @override
  String get save => 'Speichern';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get skip => 'Überspringen';

  @override
  String get deleteChat => 'Chat löschen';

  @override
  String get deleteContact => 'Kontakt löschen';

  @override
  String get deleteContactTitle => 'Kontakt löschen?';

  @override
  String deleteContactBody(String name) {
    return '$name verschwindet aus deiner Kontaktliste, der Chat mit dieser Person ebenfalls. Auf der Gegenseite ändert sich nichts. Sie kann dir später eine neue Anfrage schicken.';
  }

  @override
  String get clearChat => 'Chat leeren';

  @override
  String clearChatConfirm(String name) {
    return 'Alle Nachrichten in diesem Chat löschen? Bei $name verschwinden zusätzlich die Nachrichten, die du geschickt hast — ihre eigenen bleiben. Das kann nicht rückgängig gemacht werden.';
  }

  @override
  String get autoDeleteTimer => 'Auto-Lösch-Timer';

  @override
  String get autoDeleteHint =>
      'Neue Nachrichten in diesem Chat werden nach der gewählten Zeit automatisch gelöscht. Die Einstellung gilt für beide Seiten.';

  @override
  String get autoDeleteAfterRead => 'Direkt nach dem Lesen';

  @override
  String get chatDefault => 'Chat-Standard';

  @override
  String chatDefaultWithTimer(String timer) {
    return 'Chat-Standard ($timer)';
  }

  @override
  String messagesAutoDelete(String timer) {
    return 'Nachrichten löschen sich nach $timer';
  }

  @override
  String get onlyVisibleToYou => 'Nur für dich sichtbar';

  @override
  String get passwordProtected => 'Passwortgeschützt';

  @override
  String get lockMessage => 'Nachricht sperren';

  @override
  String get lockMessageHint =>
      'Setze ein Passwort für die nächste Nachricht. Der Empfänger muss dieses Passwort eingeben.';

  @override
  String get enterPassword => 'Passwort eingeben';

  @override
  String get setPassword => 'Passwort setzen';

  @override
  String get passwordRequired => 'Passwort erforderlich';

  @override
  String get passwordRequiredHint =>
      'Gib das Passwort ein, um diese Nachricht zu entschlüsseln.';

  @override
  String get password => 'Passwort';

  @override
  String get unlock => 'Entsperren';

  @override
  String get unlocked => 'Entsperrt';

  @override
  String get wrongPassword => 'Falsches Passwort';

  @override
  String get tapToUnlock => 'Tippen zum Entsperren';

  @override
  String get awaitingUnlock => 'Sichtbar, sobald entsperrt';

  @override
  String get unblockToSend =>
      'Hebe die Blockierung dieses Nutzers auf, um Nachrichten senden zu können.';

  @override
  String selfDestructSetTo(String dauer) {
    return 'Self-Delete wurde auf $dauer gesetzt';
  }

  @override
  String get selfDestructTurnedOff => 'Self-Delete wurde ausgeschaltet';

  @override
  String get nameThisContact => 'Kontakt benennen';

  @override
  String get nameContactHint =>
      'Gib diesem Kontakt einen Namen. Nur du kannst dieses Label sehen.';

  @override
  String get nameContactPlaceholder => 'z.B. Alex, Mama, Arbeit...';

  @override
  String get selfDestructTimerLabel => 'Selbstzerstörungs-Timer';

  @override
  String get vaultPassword => 'Tresor-Passwort';

  @override
  String get vaultPasswordDescription =>
      'Starkes Passwort nach Code-Eingabe vor dem Zugriff auf den Messenger verlangen';

  @override
  String get vaultPasswordTitle => 'Tresor gesperrt';

  @override
  String get vaultPasswordHint =>
      'Gib dein Tresor-Passwort ein, um auf den Messenger zuzugreifen.';

  @override
  String get setVaultPassword => 'Tresor-Passwort setzen';

  @override
  String get changeVaultPassword => 'Tresor-Passwort ändern';

  @override
  String get removeVaultPassword => 'Tresor-Passwort entfernen';

  @override
  String get vaultPasswordSet => 'Tresor-Passwort gesetzt';

  @override
  String get vaultPasswordRemoved => 'Tresor-Passwort entfernt';

  @override
  String get vaultPasswordRules =>
      'Mindestens 10 Zeichen, mit Gross-, Kleinbuchstaben, Zahl und Sonderzeichen.';

  @override
  String get newPassword => 'Neues Passwort';

  @override
  String get confirmPassword => 'Passwort bestätigen';

  @override
  String get passwordsDoNotMatch => 'Passwörter stimmen nicht überein';

  @override
  String get passwordTooWeak => 'Passwort erfüllt die Anforderungen nicht';

  @override
  String get copy => 'Kopieren';

  @override
  String get copied => 'Kopiert';

  @override
  String get delete => 'Löschen';

  @override
  String get deleteMessage => 'Nachricht löschen';

  @override
  String get deleteMessageConfirm =>
      'Diese Nachricht wird dauerhaft von diesem Gerät gelöscht.';

  @override
  String get deleteForMe => 'Für mich löschen';

  @override
  String get deleteForEveryone => 'Für alle löschen';

  @override
  String get deleteForEveryoneConfirm =>
      'Diese Nachricht wird für dich und den Empfänger gelöscht.';

  @override
  String get resendMessage => 'Erneut senden';

  @override
  String get messageNotSent => 'Nicht gesendet. Tippen zum erneuten Senden.';

  @override
  String get qrInvalidFormat =>
      'Ungültiges QR-Code-Format. Nur Krypta-QR-Codes werden akzeptiert.';

  @override
  String get qrUnsupportedVersion =>
      'Nicht unterstützte QR-Code-Version. Bitte App aktualisieren.';

  @override
  String get qrFingerprintMismatch =>
      'Sicherheitswarnung: Der Fingerprint im QR-Code ist manipuliert. Vorgang abgebrochen.';

  @override
  String get qrKeyMismatch =>
      'SICHERHEITSWARNUNG: Der Schlüssel vom Server stimmt NICHT mit dem QR-Code überein. Möglicher Angriff erkannt. Kontakt wurde blockiert.';

  @override
  String get qrVerified => 'Schlüssel verifiziert';

  @override
  String get verificationStale => 'Verifizierung älter als 90 Tage';

  @override
  String get verifyNow => 'Neu verifizieren';

  @override
  String get showTutorial => 'Tutorial erneut anzeigen';

  @override
  String get showTutorialSubtitle => 'Einführung wiederholen';

  @override
  String get openSourceLicenses => 'Open-Source-Lizenzen';

  @override
  String get openSourceLicensesSubtitle =>
      'Verwendete Bibliotheken und Hinweise';

  @override
  String get aboutClose => 'Schließen';

  @override
  String get confirm => 'Bestätigen';

  @override
  String lockedForSeconds(int seconds) {
    return 'Gesperrt für $seconds Sekunden.';
  }

  @override
  String wrongPasswordWarning(int remaining) {
    String _temp0 = intl.Intl.pluralLogic(
      remaining,
      locale: localeName,
      other: '$remaining Versuche',
      one: '1 Versuch',
    );
    return 'Falsches Passwort. Noch $_temp0, danach werden alle Daten gelöscht.';
  }

  @override
  String get keysNotPublishedDenied =>
      'Deine Schlüssel wurden vom Server abgelehnt – andere können dir nicht schreiben.';

  @override
  String get keysNotPublishedFailed =>
      'Deine Schlüssel konnten nicht hinterlegt werden – andere können dir nicht schreiben.';

  @override
  String get biometricUnlockReason => 'Krypta Messenger entsperren';

  @override
  String get deviceCompromised => 'Gerät möglicherweise kompromittiert.';

  @override
  String get deviceCompromisedDegraded =>
      'Gerät möglicherweise kompromittiert. Hardware-Sicherheit deaktiviert.';

  @override
  String get fieldRequired => 'Erforderlich';

  @override
  String codeMinDigits(int count) {
    return 'Mindestens $count Ziffern';
  }

  @override
  String get codeDigitsOnly => 'Nur Ziffern';

  @override
  String get deleteCodeMustDiffer =>
      'Der Löschcode muss sich vom Geheimcode unterscheiden.';

  @override
  String get setupFailed =>
      'Einrichtung fehlgeschlagen. Bitte noch einmal versuchen.';

  @override
  String get setupSecretCodeSubtitle =>
      'Diesen Code im Rechner eingeben, um den Tresor zu öffnen.';

  @override
  String get setupDeleteCodeSubtitle =>
      'Löscht sofort alles. Nur im Notfall verwenden.';

  @override
  String get contactKeyChangedWarning =>
      'Der Sicherheitsschlüssel dieses Kontakts hat sich geändert. Nachrichten sind blockiert, bis du seine Identität bestätigt hast. Scanne seinen QR-Code oder vergleicht die Sicherheitsnummern, um weiterzuschreiben.';

  @override
  String get verifyIdentity => 'Identität bestätigen';

  @override
  String get safetyNumberCompareHint =>
      'Vergleicht die Sicherheitsnummern oder scannt die QR-Codes, um die Ende-zu-Ende-Verschlüsselung zu bestätigen.';

  @override
  String get viewSafetyNumber => 'Sicherheitsnummer anzeigen';

  @override
  String get safetyNumberTitle => 'Sicherheitsnummer';

  @override
  String get safetyNumberCopied => 'Sicherheitsnummer kopiert';

  @override
  String get safetyNumberMatchHint =>
      'Vergleiche diese Nummer mit deinem Kontakt. Stimmen sie überein, ist euer Gespräch sicher.';

  @override
  String get verificationFailedKeyMismatch =>
      'Verifikation fehlgeschlagen — Schlüssel stimmen nicht überein';

  @override
  String get markVerified => 'Als bestätigt markieren';

  @override
  String get securitySettingsReason => 'Sicherheitseinstellungen ändern';

  @override
  String get vaultPasswordReAuthHint =>
      'Tresor-Passwort eingeben um Sicherheitseinstellungen zu ändern.';

  @override
  String get codeAlreadyInUse =>
      'Dieser Code wird bereits für eine andere Aktion verwendet.';

  @override
  String get deviceSecure => 'Gerät sicher';

  @override
  String get deviceCompromisedDetected => 'Kompromittierung erkannt';

  @override
  String get deviceStatusUnknown => 'Status unbekannt';

  @override
  String get deviceSecureSubtitle => 'Keine Root/Jailbreak/Frida-Indikatoren';

  @override
  String get deviceCompromisedSubtitle =>
      'Root, Jailbreak oder Instrumentierung erkannt. Hardware-Sicherheit deaktiviert.';

  @override
  String get deviceStatusUnknownSubtitle =>
      'Integritätsprüfung fehlgeschlagen — eingeschränkter Modus aktiv.';

  @override
  String get hardwareEnclave => 'Hardware-Enklave';

  @override
  String get hardwareTee => 'TEE-Schlüsselspeicher';

  @override
  String get hardwareSoftware => 'Software-Schlüsselspeicher';

  @override
  String get hardwareBoundSubtitle => 'Datenbankschlüssel an Hardware gebunden';

  @override
  String get hardwareEnclaveSubtitle => 'StrongBox/Secure Enclave verfügbar';

  @override
  String get hardwareTeeSubtitle =>
      'Schlüssel im Trusted Execution Environment';

  @override
  String get hardwareSoftwareSubtitle => 'Keine Hardware-Sicherheit verfügbar';

  @override
  String get pushNotifications => 'Push-Benachrichtigungen';

  @override
  String get pushNotificationsOn =>
      'An — der Sperrbildschirm meldet, dass etwas angekommen ist';

  @override
  String get pushNotificationsOff =>
      'Aus — Nachrichten kommen an, du erfährst es beim Öffnen der App';

  @override
  String get readReceipts => 'Lesebestätigungen';

  @override
  String get readReceiptsOn => 'Aktiv — Absender sieht, wann du liest';

  @override
  String get readReceiptsOff => 'Deaktiviert — maximale Privatsphäre';

  @override
  String get privacyPolicyBody =>
      'Krypta Chat für Android: Datenschutzerklärung\n\nStand: Dezember 2026\nOnline: https://marco-p-keller.github.io/krypta-site/privacy-android.html\n\n1. Verantwortlicher\nConnexa GmbH, Wilerstrasse 82, 8370 Sirnach, Schweiz\nDatenschutz: privacy@connexa-gmbh.ch\nSupport: support@connexa-gmbh.ch\n\n2. Welche Daten verarbeitet werden\nKrypta verarbeitet so wenig Daten wie technisch möglich:\n• Eine anonyme Kennung (Firebase Authentication). Keine E-Mail, kein Name, keine Telefonnummer.\n• Deine öffentlichen Schlüssel und eine signierte Liste ihrer Änderungen (Key Transparency), damit andere dir verschlüsselt schreiben können.\n• Ein Push-Token (Firebase Cloud Messaging), damit dein Gerät neue Nachrichten melden kann.\n• Deine Nachrichten, aber nur Ende-zu-Ende-verschlüsselt und nur bis zur Zustellung.\n• Meldungen: Meldest du einen Kontakt oder eine Nachricht, geht eine E-Mail an unseren Support mit beiden Kennungen und, falls du eine Nachricht meldest, deren Text. Du siehst alles vor dem Senden.\nNicht erhoben werden: Adressbuch, Standort, Werbe-Kennungen, Nutzungsstatistiken.\n\n3. Verschlüsselung\nNachrichten sind Ende-zu-Ende-verschlüsselt (Signal-Protokoll: X3DH und Double Ratchet, XChaCha20-Poly1305). Der Server und wir können sie nie lesen. Auf deinem Gerät liegen Chats verschlüsselt, der Schlüssel geschützt durch den Android Keystore, nichts davon in Backups.\n\n4. Speicherdauer\n• Nachrichten: vom Server gelöscht, sobald dein Kontakt sie empfangen hat; nie abgeholte spätestens nach 24 Stunden.\n• Kennung, öffentliche Schlüssel, Push-Token: bis du dein Konto löschst.\n• Meldungen: so lange, wie die Bearbeitung es erfordert, höchstens 12 Monate.\n\n5. Empfänger und Übermittlung\nWir verkaufen keine Daten und geben sie nicht für Werbung weiter. Als Auftragsverarbeiter setzen wir Google Firebase ein (Authentication, Firestore, Cloud Messaging, Cloud Functions). Die Server stehen in den USA; die Übermittlung stützt sich auf die Standardvertragsklauseln der EU-Kommission und das Swiss-US Data Privacy Framework. Mitteilungen stellt Google (Firebase Cloud Messaging) zu, ohne Nachrichteninhalt.\n\n6. Keine Tracker\nKrypta enthält keine Analyse-Werkzeuge, keine Werbung und keine Tracker.\n\n7. Löschen\nDu kannst jederzeit alles unwiderruflich löschen: in den Einstellungen mit „Konto & Daten löschen“, mit dem Löschcode im Rechner, mit der Notfall-Löschung oder nach fünf falschen Tresor-Passwörtern. Gelöscht werden die Daten auf dem Gerät und dein Konto auf dem Server.\n\n8. Deine Rechte\nNach dem Schweizer Datenschutzgesetz und, soweit anwendbar, der DSGVO hast du das Recht auf Auskunft, Berichtigung, Löschung, Datenübertragbarkeit und Widerspruch sowie auf Beschwerde bei einer Aufsichtsbehörde (in der Schweiz: EDÖB). Weil Krypta keine Namen kennt, brauchen wir für Anfragen deine Krypta-Kennung. Schreib an privacy@connexa-gmbh.ch.\n\n9. Änderungen\nDiese Erklärung kann sich ändern. Die aktuelle Fassung steht immer in der App und unter der Adresse oben.';

  @override
  String get tutStartSetup => 'Setup starten';

  @override
  String get tutWelcomeTitle => 'Willkommen bei Krypta';

  @override
  String get tutWelcomeBody =>
      'Von aussen ein Taschenrechner. Dahinter liegen deine Nachrichten, verschlüsselt.';

  @override
  String get tutAddContactsTitle => 'Kontakte hinzufügen';

  @override
  String get tutChatFeaturesIntro =>
      'Zusätzliche Funktionen für deine Nachrichten.';

  @override
  String get tutLockMessageDesc =>
      'Sende Nachrichten, die mit einem Passwort geschützt sind.';

  @override
  String get tutAutoDeleteDesc =>
      'Für den ganzen Chat oder für eine einzelne Nachricht. Gelöscht wird nach der Zustellung.';

  @override
  String get tutReadyTitle => 'Fertig';

  @override
  String get tutReadyBody => 'Ein Punkt fehlt noch. Er ist der wichtigste.';

  @override
  String get language => 'Sprache';

  @override
  String get chooseLanguage => 'Wähle deine Sprache';

  @override
  String get deviceSecuritySection => 'Gerätesicherheit';

  @override
  String get tutChatFeaturesTitle => 'Nachrichten';

  @override
  String get blockContact => 'Blockieren';

  @override
  String get authentication => 'Authentifizierung';

  @override
  String get contactRequestTitle => 'Kontaktanfrage';

  @override
  String get contactRequestIncomingHint =>
      'Diese Person möchte dir schreiben. Schreiben könnt ihr euch erst, wenn du annimmst.';

  @override
  String get acceptRequest => 'Annehmen';

  @override
  String get declineRequest => 'Ablehnen';

  @override
  String get contactRequestSent => 'Anfrage gesendet';

  @override
  String get contactRequestWaitingHint =>
      'Schreiben kannst du, sobald die andere Person annimmt.';

  @override
  String get resendRequest => 'Erneut anfragen';

  @override
  String get acceptToReply => 'Nimm die Anfrage an, um zu antworten';

  @override
  String get requestBadge => 'Anfrage';

  @override
  String get blockContactConfirm =>
      'Diese Person blockieren? Sie kann dir dann nicht mehr schreiben und erfährt nichts davon.';

  @override
  String get unblockContact => 'Blockierung aufheben';

  @override
  String get contactBlocked => 'Blockiert';

  @override
  String get minute1 => '1 Minute';

  @override
  String get welcomeBack => 'Willkommen zurück';

  @override
  String get minutes30 => '30 Minuten';

  @override
  String get screenshotByYou => 'Du hast einen Screenshot vom Chat gemacht';

  @override
  String screenshotByPeer(String name) {
    return '$name hat einen Screenshot vom Chat gemacht';
  }

  @override
  String get recordingByYou => 'Du nimmst den Bildschirm auf';

  @override
  String recordingByPeer(String name) {
    return '$name nimmt den Bildschirm auf';
  }

  @override
  String get screenshotNotice => 'Screenshot-Hinweis';

  @override
  String get screenshotNoticeDescription =>
      'Beide Seiten erfahren von Screenshots und Bildschirmaufnahmen';

  @override
  String get privacyPolicy => 'Datenschutzerklärung';

  @override
  String get legalSection => 'Rechtliches';

  @override
  String get identityTitle => 'Identität';

  @override
  String get identityVerified => 'Bestätigt';

  @override
  String get identityBadge => 'Sicher';

  @override
  String get scanSafetyNumber => 'Code scannen';

  @override
  String get safetyNumberScanHint =>
      'Richte die Kamera auf die Sicherheitsnummer deines Kontakts';

  @override
  String safetyNumberMatches(String name) {
    return 'Die Nummern stimmen überein — $name ist bestätigt.';
  }

  @override
  String get safetyNumberDiffers => 'Die Nummern stimmen nicht überein.';

  @override
  String get safetyNumberDiffersHint =>
      'Möglicherweise hört jemand mit. Schick nichts Vertrauliches, bis ihr das persönlich geklärt habt.';

  @override
  String get safetyNumberNotRecognised =>
      'Das ist keine Sicherheitsnummer. Scanne den Code, der bei deinem Kontakt unter der Sicherheitsnummer steht.';

  @override
  String get verifiedContact => 'bestätigt';

  @override
  String accountGone(String name) {
    return '$name gibt es nicht mehr';
  }

  @override
  String get accountGoneCannotWrite =>
      'Dieses Konto existiert nicht mehr — hier lässt sich nichts mehr schreiben.';

  @override
  String get identityKeyConfirmed => 'Sicherheitsschlüssel bestätigt';

  @override
  String get identityNotConfirmed => 'Kontakt nicht bestätigt';

  @override
  String get identityConfirmedHint =>
      'Der Sicherheitsschlüssel dieses Kontakts wurde mit deinem Gerät abgeglichen. Das bestätigt den Schlüssel, nicht wer das Telefon gerade in der Hand hält.';

  @override
  String get identityNotConfirmedHint =>
      'Eure Nachrichten sind so oder so Ende-zu-Ende verschlüsselt. Vergleicht zusätzlich den QR-Code oder die Sicherheitsnummer, um auch den Sicherheitsschlüssel zu bestätigen.';

  @override
  String get identityAlreadyConfirmed =>
      'Sicherheitsschlüssel bereits bestätigt';

  @override
  String scanContactQr(String name) {
    return 'QR-Code von $name scannen';
  }

  @override
  String get blockKeepsVerification =>
      'Der gespeicherte Sicherheitsstatus bleibt erhalten.';

  @override
  String unblockedVerified(String name) {
    return '$name wurde entblockiert. Der Kontakt bleibt bestätigt.';
  }

  @override
  String unblockedUnverified(String name) {
    return '$name wurde entblockiert. Der Sicherheitsschlüssel wurde noch nicht bestätigt.';
  }

  @override
  String unblockedKeyChanged(String name) {
    return '$name wurde entblockiert. Der Sicherheitsschlüssel hat sich geändert und muss erneut bestätigt werden.';
  }

  @override
  String get tutDCalculator =>
      'Freiwillig. Der Rechner vor dem Messenger rechnet wirklich, und niemand sieht ihm etwas an.';

  @override
  String get tutTEncrypted => 'Ende zu Ende';

  @override
  String get tutDEncrypted =>
      'Nur du und dein Kontakt könnt mitlesen. Der Server sieht nichts.';

  @override
  String get tutDLanguage => 'Sieben Sprachen. Jederzeit umstellbar.';

  @override
  String get tutAccessTitle => 'Dein Zugang';

  @override
  String get tutAccessIntro =>
      'Vier Dinge schützen den Messenger. Jedes ist freiwillig, jedes geht auch später.';

  @override
  String get tutTSecretCode => 'Geheimcode';

  @override
  String get tutDSecretCode =>
      'Im Rechner eintippen und Gleich drücken. Der Messenger geht auf. Du kannst das überspringen.';

  @override
  String get tutTDeleteCode => 'Löschcode';

  @override
  String get tutDDeleteCode =>
      'Ein zweiter Code. Er löscht alles sofort, ohne Rückfrage.';

  @override
  String get tutDVault =>
      'Ein zusätzliches Passwort nach dem Code. Freiwillig, aber empfohlen.';

  @override
  String get tutDScreenLock =>
      'Face ID statt Tippen. Beim Weglegen sperrt die App von selbst.';

  @override
  String get tutContactsIntro =>
      'Zwei Wege hinzu. Und einer, um ganz sicher zu sein.';

  @override
  String get tutDAddById =>
      'Deine ID austauschen und eingeben. Funktioniert auch aus der Ferne.';

  @override
  String get tutTRequest => 'Anfrage';

  @override
  String get tutDRequest =>
      'Die Gegenseite muss deine Anfrage annehmen, bevor ihr chatten könnt.';

  @override
  String get tutDQr =>
      'QR-Code zeigen oder scannen, um Kontakte direkt hinzuzufügen.';

  @override
  String get tutDSafetyNumber =>
      'Sicherheitsnummern vergleichen, um die Identität eures Kontakts und die Ende-zu-Ende-Verschlüsselung zu verifizieren.';

  @override
  String get tutProtectTitle => 'Schutz';

  @override
  String get tutProtectIntro => 'Mehr Kontrolle über deine Chats und Kontakte.';

  @override
  String get tutDScreenshot =>
      'Du wirst immer benachrichtigt, wenn ein Screenshot oder eine Bildschirmaufnahme des Chats erstellt wird.';

  @override
  String get tutDBlock =>
      'Blockiere Kontakte, damit sie dich nicht mehr kontaktieren können, bis du sie wieder freigibst.';

  @override
  String get tutDClear =>
      'Lösche den Chatverlauf jederzeit. Deine gesendeten Nachrichten werden auf beiden Geräten unwiderruflich gelöscht.';

  @override
  String get tutDDeleteChat =>
      'Entferne den ganzen Chat aus deiner Liste. Deine gesendeten Nachrichten werden auf beiden Geräten gelöscht.';

  @override
  String get tutTEmergency => 'Notfall-Löschung';

  @override
  String get tutDEmergency =>
      'Löscht alles: Account, Nachrichten und Historie – als wärst du nie da gewesen.';

  @override
  String get tutDSettings => 'Sprache, Tresor und Codes änderst du dort.';

  @override
  String get tutTAgain => 'Diese Einführung';

  @override
  String get tutDAgain =>
      'Steht in den Einstellungen. Du kannst sie jederzeit erneut lesen.';

  @override
  String get onceOnlyMessage => 'Einmal ansehen';

  @override
  String get openOnceMessage => 'Öffnen';

  @override
  String get onceOnlyHiddenHint => 'Nur einmal zu öffnen';

  @override
  String get onceOnlySentHint => 'Einmalige Nachricht gesendet';

  @override
  String get onceOnlyConfirmTitle => 'Nur einmal zu öffnen';

  @override
  String get onceOnlyConfirmBody =>
      'Diese Nachricht kann nur einmal geöffnet werden. Sobald du sie schliesst, wird sie dauerhaft entfernt. Das gilt auch, wenn etwas dazwischenkommt.';

  @override
  String get onceOnlyScreenshotHint =>
      'Ein Screenshot lässt sich nicht verhindern. Du erfährst davon.';

  @override
  String get onceOnlyConfirmAction => 'Bestätigen und öffnen';

  @override
  String get tutDOnceOnly =>
      'Sende Nachrichten, die nur einmal geöffnet und gelesen werden können.';

  @override
  String get aboutSecurityLine =>
      'Ende-zu-Ende verschlüsselt. Die Schlüssel liegen nur auf deinem Gerät.';

  @override
  String get securityDetails => 'Sicherheitsdetails';

  @override
  String get secIntro =>
      'Wie Krypta deine Nachrichten schützt, vom Gerät über die Zustellung bis zum Server. Alle Angaben stammen aus dem tatsächlichen Aufbau der App.';

  @override
  String get secMessagesTitle => 'Nachrichtenverschlüsselung';

  @override
  String get secMessagesBody =>
      'Jede Nachricht wird auf deinem Gerät verschlüsselt und erst auf dem Gerät des Empfängers wieder lesbar. Verschlüsselt und authentifiziert in einem Schritt, mit zusätzlichen Daten im Siegel: eine veränderte Nachricht wird abgewiesen statt entschlüsselt.';

  @override
  String get secExchangeTitle => 'Schlüsselaustausch';

  @override
  String get secExchangeBody =>
      'Beim ersten Kontakt einigen sich beide Geräte auf ein gemeinsames Geheimnis, ohne es je zu übertragen. Dafür werden drei Diffie-Hellman-Anteile gebildet und daraus der Sitzungsschlüssel abgeleitet. Der Server sieht dabei nur öffentliche Schlüssel.';

  @override
  String get secForwardTitle => 'Forward Secrecy';

  @override
  String get secForwardBody =>
      'Für jede Nachricht wird ein neuer Schlüssel abgeleitet und der alte verworfen. Wer einen Schlüssel erbeutet, kann damit weder ältere noch spätere Nachrichten lesen. Verpasste Nachrichten holen auf, ohne diese Eigenschaft aufzugeben.';

  @override
  String get secIdentityTitle => 'Identität und Verifikation';

  @override
  String get secIdentityBody =>
      'Jedes Gerät hat ein Identitätsschlüsselpaar. Vorabschlüssel und Transparenzeinträge sind signiert, damit ein Server sie nicht unbemerkt austauschen kann. Die Sicherheitsnummer wird aus beiden Identitäten berechnet und ist auf beiden Geräten dieselbe.';

  @override
  String get secPasswordTitle => 'Passwörter und Codes';

  @override
  String get secPasswordBody =>
      'Passwörter und Codes werden nie gespeichert, sondern nur ihre Ableitung. Das Verfahren ist absichtlich langsam und speicherhungrig, damit sich Versuche nicht in Masse durchprobieren lassen.';

  @override
  String get secLocalTitle => 'Auf dem Gerät';

  @override
  String get secLocalBody =>
      'Nachrichten und Schlüssel liegen verschlüsselt im App-Speicher. Der Hauptschlüssel liegt im Schlüsselbund des Betriebssystems und ist erst nach der ersten Entsperrung des Geräts lesbar. Wo vorhanden, wird er zusätzlich von einem Sicherheitschip umschlossen.';

  @override
  String get secServerTitle => 'Server und Zustellung';

  @override
  String get secServerBody =>
      'Der Server nimmt verschlüsselte Sendungen entgegen und leitet sie weiter. Er hat zu keinem Zeitpunkt einen Schlüssel und sieht keinen Inhalt. Für die Zustellung dient eine kurzlebige Kennung des Empfängers. Zugestellte Sendungen werden entfernt.';

  @override
  String get secTransportTitle => 'Transport';

  @override
  String get secTransportBody =>
      'Die Verbindung ist verschlüsselt, und die App akzeptiert nur die erwarteten Zertifikate. Das gilt auf Betriebssystemebene und damit für jede Verbindung der App.';

  @override
  String get secFooter =>
      'Stand dieser Angaben: die eingebaute Version oben. Sie beschreiben Verfahren und Parameter, keine Schlüssel.';

  @override
  String get yesterday => 'Gestern';

  @override
  String get previewYou => 'Du';

  @override
  String get previewLocked => 'Passwortgeschützte Nachricht';

  @override
  String get previewScreenshot => 'Screenshot';

  @override
  String get previewRecording => 'Bildschirmaufnahme';

  @override
  String get previewAccountGone => 'Konto gelöscht';

  @override
  String get previewRuleChanged => 'Löschregel geändert';

  @override
  String get chatPreview => 'Nachrichtenvorschau';

  @override
  String get chatPreviewOn => 'Die Chatliste zeigt die letzte Nachricht';

  @override
  String get chatPreviewOff => 'Die Chatliste zeigt nur, dass etwas da ist';

  @override
  String get messageRuleTitle => 'Für diese Nachricht';

  @override
  String get messageRuleHint =>
      'Gilt nur für die nächste Nachricht. Danach gilt wieder, was für den Chat eingestellt ist.';

  @override
  String get messageRuleDefault => 'Einstellung des Chats';

  @override
  String get messageTimerSection => 'Timer für diese Nachricht';

  @override
  String messageTimerWith(String timer) {
    return 'Timer: $timer';
  }

  @override
  String get burnAfterReadingMessage => 'Nach Ansehen löschen';

  @override
  String get burnAfterReadingHint =>
      'Gelesen und Chat verlassen: weg, auf beiden Geräten.';

  @override
  String get calculatorLock => 'Taschenrechner-Sperre';

  @override
  String get calculatorLockOn =>
      'Der Rechner steht vor dem Messenger. Geheimcode eintippen und Gleich drücken.';

  @override
  String get calculatorLockOff => 'Die App öffnet den Messenger direkt.';

  @override
  String get calculatorLockEnabledHint => 'Taschenrechner eingerichtet';

  @override
  String get calculatorLockDisabledHint => 'Taschenrechner abgeschaltet';

  @override
  String get calculatorLockDisableTitle => 'Taschenrechner abschalten?';

  @override
  String get calculatorLockDisableBody =>
      'Die App öffnet dann direkt den Messenger. Geheimcode und Löschcode werden gelöscht; du kannst den Rechner jederzeit wieder einrichten.';

  @override
  String get calculatorLockDisableAction => 'Abschalten';

  @override
  String get skipSetup => 'Überspringen';

  @override
  String get setupOptionalHint =>
      'Der Taschenrechner ist freiwillig. Du kannst ihn überspringen und später in den Einstellungen einrichten.';

  @override
  String get lockedHint => 'Zum Öffnen entsperren.';

  @override
  String get unlockAction => 'Entsperren';

  @override
  String get tutDBurnAfterRead =>
      'Gelesen und Chat verlassen: weg, auf beiden Geräten.';

  @override
  String reportTitle(String name) {
    return '$name melden?';
  }

  @override
  String get reportAndBlock => 'Melden und blockieren';

  @override
  String get reportOnly => 'Nur melden';

  @override
  String get reportExplainContact =>
      'Krypta kann deine Chats nicht lesen. Die Meldung geht per E-Mail an den Support, mit der Kennung dieses Kontakts. Wir prüfen jede Meldung und sperren Konten, die gegen die Regeln verstoßen.';

  @override
  String get reportExplainMessage =>
      'Krypta kann deine Chats nicht lesen. Die Meldung geht per E-Mail an den Support, mit der Kennung dieses Kontakts und dem Text dieser Nachricht. Wir prüfen jede Meldung und sperren Konten, die gegen die Regeln verstoßen.';

  @override
  String get reportNoMailTitle => 'Keine Mail-App gefunden';

  @override
  String get reportCopyAddress => 'Adresse kopieren';

  @override
  String get reportNoMailBody =>
      'Schreib an den Support und nenne die Kennung des Kontakts:';

  @override
  String get reportContact => 'Kontakt melden';

  @override
  String get reportAction => 'Melden';

  @override
  String get reportMailSubject => 'Krypta Chat: Meldung';

  @override
  String get reportMailIntro => 'Beschreibe kurz, was passiert ist:';

  @override
  String reportMailReportedId(String id) {
    return 'Gemeldete Kennung: $id';
  }

  @override
  String reportMailMyId(String id) {
    return 'Meine Kennung: $id';
  }

  @override
  String get reportMailMessage => 'Gemeldete Nachricht:';

  @override
  String get recommendKrypta => 'Krypta weiterempfehlen';

  @override
  String get rateKrypta => 'Krypta bewerten';

  @override
  String get inviteFriends => 'Freunde einladen';

  @override
  String get inviteEmptyHint =>
      'Füge jemanden per QR-Code oder Kennung hinzu oder lade Freunde zu Krypta ein.';

  @override
  String get inviteMessage =>
      'Lass uns auf Krypta schreiben: Ende-zu-Ende-verschlüsselt, ohne Telefonnummer. Hol dir die App:';

  @override
  String inviteMyId(String id) {
    return 'Meine Krypta-Kennung: $id';
  }

  @override
  String get inviteGetApp => 'Krypta laden:';
}
