# -*- coding: utf-8 -*-
"""Erzeugt die statische Webseite für Krypta Chat (GitHub Pages, Repo krypta-site).

Aufruf (aus dem Krypta-Repo):
    python3 -I scripts/website/build_site.py . ../krypta-site
Danach im Repo krypta-site committen und pushen; GitHub Pages veröffentlicht nach
etwa einer Minute. Bilder (icon.png, shots/*.jpg) liegen nur im Repo krypta-site.

Die Datenschutzerklärung kommt wortgleich aus der App
(ios-native/Krypta/Resources/Localizable.xcstrings, Schlüssel privacy.policy.body),
damit App und Webseite nie auseinanderlaufen (CLAUDE.md, Regel 6).
"""
import html, json, os, re, sys

REPO, OUT = sys.argv[1], sys.argv[2]
BASE = "https://marco-p-keller.github.io/krypta-site/"
APP_ID = "6754332196"
PT = "126798022"  # Anbieter-Kennung (Provider Token) für Kampagnenlinks in App Analytics
STORE = lambda ct: f"https://apps.apple.com/app/apple-store/id{APP_ID}?pt={PT}&amp;ct={ct}&amp;mt=8"
LANGS = ["de", "en", "fr", "it", "es", "nl", "pt"]
ANDROID_LANGS = LANGS  # die Android-App (Flutter, lib/l10n) hat dieselben 7 Sprachen
LANG_NAMES = {"de": "Deutsch", "en": "English", "fr": "Français", "it": "Italiano", "es": "Español", "nl": "Nederlands", "pt": "Português"}
UPDATED = "2026-12-07"

def esc(t):
    return html.escape(t, quote=False)

def linkify(t):
    t = esc(t)
    t = re.sub(r"([\w.+-]+@connexa-gmbh\.ch)", r'<a href="mailto:\1">\1</a>', t)
    t = re.sub(r"(https://[^\s<]+)", r'<a href="\1">\1</a>', t)
    return t

def suffix(lang):
    return "" if lang == "de" else f"-{lang}"

# ---------------------------------------------------------------------------
# Texte
# ---------------------------------------------------------------------------
UI = {
 "de": dict(privacy="Datenschutz", support="Support", imprint="Impressum", home="Krypta Chat", get="Im App Store laden", lang="Sprache"),
 "en": dict(privacy="Privacy", support="Support", imprint="Imprint", home="Krypta Chat", get="Download on the App Store", lang="Language"),
 "fr": dict(privacy="Confidentialité", support="Assistance", imprint="Mentions légales", home="Krypta Chat", get="Télécharger dans l’App Store", lang="Langue"),
 "it": dict(privacy="Privacy", support="Assistenza", imprint="Note legali", home="Krypta Chat", get="Scarica dall’App Store", lang="Lingua"),
 "es": dict(privacy="Privacidad", support="Soporte", imprint="Aviso legal", home="Krypta Chat", get="Descargar en el App Store", lang="Idioma"),
 "nl": dict(privacy="Privacy", support="Support", imprint="Colofon", home="Krypta Chat", get="Download in de App Store", lang="Taal"),
 "pt": dict(privacy="Privacidade", support="Suporte", imprint="Aviso legal", home="Krypta Chat", get="Baixar na App Store", lang="Idioma"),
}

SUPPORT = {
 "de": dict(
  title="Hilfe und Support",
  intro="Fragen zu Krypta Chat? Hier stehen die wichtigsten Antworten. Wenn etwas fehlt, schreib uns.",
  contact_h="Kontakt",
  contact=["E-Mail: support@connexa-gmbh.ch", "Gib bei Fragen zu deinem Konto deine Krypta-Kennung an (Einstellungen). Schick uns nie deinen Geheimcode oder dein Tresor-Passwort."],
  report_h="Melden und Blockieren",
  report=["Nachricht melden: Nachricht lange drücken und „Melden“ wählen.",
          "Kontakt melden oder blockieren: in der Chatliste den Chat lange drücken, „Kontaktinfo“ öffnen und „Kontakt melden“ oder „Kontakt blockieren“ wählen.",
          "Kontaktanfrage melden: unter der Anfrage „Melden“ antippen."],
  report_after="Meldungen gehen per E-Mail an unseren Support. Wir prüfen jede Meldung innerhalb von 24 Stunden und sperren Konten, die gegen die Regeln verstoßen.",
  delete_h="Konto löschen",
  delete="Einstellungen → „Alles löschen“ löscht sofort alle Daten auf dem iPhone und dein Konto auf dem Server. Wenn du die App löschst, ist dein Konto ebenfalls weg: Nach einer Neuinstallation beginnt Krypta mit einer neuen Einrichtung.",
  disguise_h="Rechner-Tarnung und Codes",
  disguise="Ist die Tarnung eingerichtet, öffnet dein Geheimcode gefolgt von „=“ die Chats. Der Löschcode löscht alles. Beide Codes kennt nur dein iPhone; wir können sie nicht wiederherstellen. Unter Einstellungen → „Als Rechner tarnen“ kannst du die Tarnung ändern oder ausschalten.",
  more="Weitere Antworten stehen in den häufigen Fragen auf der Startseite."),
 "en": dict(
  title="Help and support",
  intro="Questions about Krypta Chat? Here are the most important answers. If something is missing, write to us.",
  contact_h="Contact",
  contact=["Email: support@connexa-gmbh.ch", "For questions about your account, include your Krypta ID (Settings). Never send us your secret code or vault password."],
  report_h="Report and block",
  report=["Report a message: long-press the message and choose “Report”.",
          "Report or block a contact: long-press the chat in the chat list, open “Contact Info” and choose “Report Contact” or “Block Contact”.",
          "Report a contact request: tap “Report” below the request."],
  report_after="Reports reach our support by email. We review every report within 24 hours and suspend accounts that break the rules.",
  delete_h="Delete your account",
  delete="Settings → “Erase Everything” immediately deletes all data on your iPhone and your account on the server. If you delete the app, your account is gone as well: after a reinstall, Krypta starts with a new setup.",
  disguise_h="Calculator disguise and codes",
  disguise="If the disguise is set up, your secret code followed by “=” opens your chats. The erase code deletes everything. Only your iPhone knows both codes; we cannot recover them. In Settings → “Disguise as Calculator” you can change or turn off the disguise.",
  more="More answers are in the FAQ on the home page."),
 "fr": dict(
  title="Aide et assistance",
  intro="Des questions sur Krypta Chat ? Voici les réponses les plus importantes. S’il manque quelque chose, écris-nous.",
  contact_h="Contact",
  contact=["E-mail : support@connexa-gmbh.ch", "Pour toute question sur ton compte, indique ton identifiant Krypta (Réglages). Ne nous envoie jamais ton code secret ni ton mot de passe du coffre."],
  report_h="Signaler et bloquer",
  report=["Signaler un message : appuie longuement sur le message et choisis « Signaler ».",
          "Signaler ou bloquer un contact : dans la liste, appuie longuement sur la discussion, ouvre « Infos du contact » et choisis « Signaler le contact » ou « Bloquer le contact ».",
          "Signaler une demande de contact : touche « Signaler » sous la demande."],
  report_after="Les signalements parviennent à notre assistance par e-mail. Nous examinons chaque signalement dans les 24 heures et suspendons les comptes qui enfreignent les règles.",
  delete_h="Supprimer ton compte",
  delete="Réglages → « Tout effacer » supprime immédiatement toutes les données de ton iPhone et ton compte sur le serveur. Si tu supprimes l’app, ton compte disparaît aussi : après une réinstallation, Krypta recommence par une nouvelle configuration.",
  disguise_h="Déguisement en calculatrice et codes",
  disguise="Si le déguisement est configuré, ton code secret suivi de « = » ouvre tes discussions. Le code d’effacement supprime tout. Seul ton iPhone connaît ces deux codes ; nous ne pouvons pas les récupérer. Dans Réglages → « Déguiser en calculatrice », tu peux modifier ou désactiver le déguisement.",
  more="D’autres réponses figurent dans la FAQ de la page d’accueil (en anglais)."),
 "it": dict(
  title="Aiuto e assistenza",
  intro="Domande su Krypta Chat? Ecco le risposte più importanti. Se manca qualcosa, scrivici.",
  contact_h="Contatto",
  contact=["E-mail: support@connexa-gmbh.ch", "Per domande sul tuo account indica il tuo ID Krypta (Impostazioni). Non inviarci mai il tuo codice segreto o la password della cassaforte."],
  report_h="Segnalare e bloccare",
  report=["Segnalare un messaggio: tieni premuto il messaggio e scegli «Segnala».",
          "Segnalare o bloccare un contatto: nell’elenco tieni premuta la chat, apri «Info contatto» e scegli «Segnala contatto» o «Blocca contatto».",
          "Segnalare una richiesta di contatto: tocca «Segnala» sotto la richiesta."],
  report_after="Le segnalazioni arrivano via e-mail alla nostra assistenza. Esaminiamo ogni segnalazione entro 24 ore e sospendiamo gli account che violano le regole.",
  delete_h="Eliminare l’account",
  delete="Impostazioni → «Cancella tutto» elimina subito tutti i dati sull’iPhone e il tuo account sul server. Se elimini l’app, anche il tuo account sparisce: dopo una nuova installazione Krypta ricomincia con una nuova configurazione.",
  disguise_h="Travestimento da calcolatrice e codici",
  disguise="Se il travestimento è attivo, il tuo codice segreto seguito da «=» apre le chat. Il codice di cancellazione elimina tutto. Solo il tuo iPhone conosce i due codici; non possiamo recuperarli. In Impostazioni → «Travesti da calcolatrice» puoi modificare o disattivare il travestimento.",
  more="Altre risposte si trovano nelle FAQ della pagina iniziale (in inglese)."),
 "es": dict(
  title="Ayuda y soporte",
  intro="¿Preguntas sobre Krypta Chat? Aquí están las respuestas más importantes. Si falta algo, escríbenos.",
  contact_h="Contacto",
  contact=["Correo: support@connexa-gmbh.ch", "Si tu pregunta es sobre tu cuenta, indica tu ID de Krypta (Ajustes). Nunca nos envíes tu código secreto ni la contraseña de la bóveda."],
  report_h="Denunciar y bloquear",
  report=["Denunciar un mensaje: mantén pulsado el mensaje y elige «Denunciar».",
          "Denunciar o bloquear un contacto: en la lista, mantén pulsado el chat, abre «Info del contacto» y elige «Denunciar contacto» o «Bloquear contacto».",
          "Denunciar una solicitud de contacto: toca «Denunciar» debajo de la solicitud."],
  report_after="Las denuncias llegan a nuestro soporte por correo. Revisamos cada denuncia en 24 horas y suspendemos las cuentas que incumplen las normas.",
  delete_h="Eliminar tu cuenta",
  delete="Ajustes → «Borrar todo» elimina al instante todos los datos del iPhone y tu cuenta en el servidor. Si eliminas la app, tu cuenta también desaparece: tras reinstalarla, Krypta empieza con una nueva configuración.",
  disguise_h="Disfraz de calculadora y códigos",
  disguise="Si el disfraz está configurado, tu código secreto seguido de «=» abre tus chats. El código de borrado lo elimina todo. Solo tu iPhone conoce ambos códigos; no podemos recuperarlos. En Ajustes → «Disfrazar de calculadora» puedes cambiar o desactivar el disfraz.",
  more="Más respuestas en las preguntas frecuentes de la página de inicio (en inglés)."),
 "nl": dict(
  title="Hulp en support",
  intro="Vragen over Krypta Chat? Hier staan de belangrijkste antwoorden. Mist er iets, schrijf ons dan.",
  contact_h="Contact",
  contact=["E-mail: support@connexa-gmbh.ch", "Vermeld bij vragen over je account je Krypta-ID (Instellingen). Stuur ons nooit je geheime code of kluiswachtwoord."],
  report_h="Melden en blokkeren",
  report=["Bericht melden: houd het bericht ingedrukt en kies ‘Melden’.",
          "Contact melden of blokkeren: houd de chat in de lijst ingedrukt, open ‘Contactinfo’ en kies ‘Contact melden’ of ‘Contact blokkeren’.",
          "Contactverzoek melden: tik onder het verzoek op ‘Melden’."],
  report_after="Meldingen komen per e-mail bij onze support binnen. We bekijken elke melding binnen 24 uur en blokkeren accounts die de regels overtreden.",
  delete_h="Account verwijderen",
  delete="Instellingen → ‘Alles wissen’ verwijdert direct alle gegevens op je iPhone en je account op de server. Verwijder je de app, dan is je account ook weg: na een nieuwe installatie begint Krypta met een nieuwe configuratie.",
  disguise_h="Rekenmachine-vermomming en codes",
  disguise="Is de vermomming ingesteld, dan opent je geheime code gevolgd door ‘=’ je chats. De wiscode wist alles. Alleen je iPhone kent beide codes; wij kunnen ze niet herstellen. Via Instellingen → ‘Vermommen als rekenmachine’ wijzig je de vermomming of schakel je haar uit.",
  more="Meer antwoorden staan in de veelgestelde vragen op de startpagina (in het Engels)."),
 "pt": dict(
  title="Ajuda e suporte",
  intro="Dúvidas sobre o Krypta Chat? Aqui estão as respostas mais importantes. Se faltar algo, escreva-nos.",
  contact_h="Contacto",
  contact=["E-mail: support@connexa-gmbh.ch", "Em questões sobre a sua conta, indique o seu ID do Krypta (Ajustes). Nunca nos envie o seu código secreto nem a senha do cofre."],
  report_h="Denunciar e bloquear",
  report=["Denunciar uma mensagem: mantenha a mensagem pressionada e escolha «Denunciar».",
          "Denunciar ou bloquear um contacto: na lista, mantenha a conversa pressionada, abra «Informações do contato» e escolha «Denunciar contacto» ou «Bloquear contato».",
          "Denunciar um pedido de contacto: toque em «Denunciar» abaixo do pedido."],
  report_after="As denúncias chegam ao nosso suporte por e-mail. Analisamos cada denúncia em 24 horas e suspendemos contas que violem as regras.",
  delete_h="Eliminar a sua conta",
  delete="Ajustes → «Apagar tudo» elimina de imediato todos os dados do iPhone e a sua conta no servidor. Se eliminar a app, a sua conta também desaparece: após reinstalar, o Krypta começa com uma nova configuração.",
  disguise_h="Disfarce de calculadora e códigos",
  disguise="Se o disfarce estiver configurado, o seu código secreto seguido de «=» abre as conversas. O código de apagamento apaga tudo. Só o seu iPhone conhece os dois códigos; não os podemos recuperar. Em Ajustes → «Disfarçar de calculadora» pode alterar ou desativar o disfarce.",
  more="Mais respostas nas perguntas frequentes da página inicial (em inglês)."),
}

LANDING = {
 "de": dict(
  title="Krypta Chat: sicherer Messenger ohne Telefonnummer",
  desc="Krypta Chat ist ein Ende-zu-Ende-verschlüsselter Messenger ohne Telefonnummer, ohne Tracker und ohne Werbung. Auf Wunsch als funktionierender Rechner getarnt. Von der Connexa GmbH, Schweiz.",
  h1a="Sicherer Messenger", h1b="ohne Telefonnummer.",
  lead="Ende-zu-Ende-verschlüsselt, ohne Tracker, ohne Werbung. Auf Wunsch öffnet sich Krypta als voll funktionierender Rechner, und erst dein Geheimcode öffnet die Chats.",
  chips=["Keine Werbung", "Keine Tracker", "Aus der Schweiz"],
  how="So funktioniert’s",
  cards=[("Ohne Telefonnummer", "Krypta erstellt eine anonyme Kennung, ohne Telefonnummer, E-Mail oder Namen. Kontakte fügst du per QR-Code oder Kennung hinzu. Fremde können dir nur eine Anfrage schicken, die du annehmen musst."),
         ("Auf Wunsch ein Rechner", "Bei der Einrichtung kannst du Krypta als Rechner tarnen, der wirklich rechnet. Dein Geheimcode und „=“ öffnen die Chats, ein separater Löschcode löscht im Ernstfall alles. Auf dem Home-Bildschirm heißt die App weiterhin „Krypta Chat“."),
         ("Spurlos zugestellt", "Jede Nachricht ist Ende-zu-Ende-verschlüsselt. Der Server löscht sie, sobald dein Kontakt sie empfangen hat. Löschfristen, „einmal ansehen“ und passwortgeschützte Nachrichten bestimmen, wie lange etwas existiert.")],
  feat_h="Alles, was ein Messenger können muss",
  feats=["Einzel- und Gruppenchats", "Fotos, Videos, Sprachnachrichten und Dateien, verschlüsselt", "Antworten, Reaktionen, Bearbeiten, Suche, Archiv", "Mitteilungen zeigen, wer geschrieben hat, nie den Inhalt", "Face ID und zusätzliches Tresor-Passwort", "Notfallknopf und automatisches Löschen", "Schutz vor Bildschirmfotos und Aufnahmen", "Kontakte und Nachrichten melden und blockieren"],
  sec_h="Nachprüfbare Sicherheit",
  sec="X3DH und Double Ratchet, XChaCha20-Poly1305, Argon2id. Sicherheitsnummern und Key Transparency zeigen, ob sich jemand zwischen euch geschaltet hat. Krypta enthält keine Analyse-Werkzeuge und keine Werbung. Die Server betreibt Google Firebase; Inhalte sind dort nur verschlüsselt und für Google nicht lesbar.",
  shots_h="Einblicke",
  shot_alt=["Chatliste von Krypta", "Verschlüsselter Chat", "Krypta als Rechner getarnt", "Notfallknopf löscht alles"],
  faq_h="Häufige Fragen",
  faq=[("Brauche ich eine Telefonnummer oder E-Mail-Adresse?", "Nein. Krypta erstellt eine anonyme Kennung. Kontakte fügst du per QR-Code oder Kennung hinzu, ein Adressbuch wird nie gelesen."),
       ("Wie funktioniert die Rechner-Tarnung?", "Sie ist freiwillig. Wenn du sie bei der Einrichtung wählst, öffnet sich Krypta als funktionierender Rechner. Dein eigener Geheimcode und „=“ öffnen die Chats, ein separater Löschcode löscht alles. Du kannst die Tarnung jederzeit in den Einstellungen ausschalten."),
       ("Kann jemand meine Nachrichten mitlesen?", "Nein. Nachrichten sind Ende-zu-Ende-verschlüsselt (X3DH, Double Ratchet, XChaCha20-Poly1305). Weder der Server noch wir können sie lesen. Mit der Sicherheitsnummer prüfst du, dass niemand dazwischen ist."),
       ("Wo werden meine Nachrichten gespeichert?", "Verschlüsselt auf euren iPhones. Der Server löscht eine Nachricht, sobald sie zugestellt ist; nie abgeholte Nachrichten nach spätestens 24 Stunden, Anhänge nach spätestens 48 Stunden."),
       ("Was passiert, wenn ich die App lösche?", "Dann sind deine Chats und dein Konto weg. Nach einer Neuinstallation beginnt Krypta mit einer neuen Einrichtung. Es gibt bewusst kein Backup in der Cloud."),
       ("Was macht der Notfallknopf?", "Wenn du ihn 0,6 Sekunden gedrückt hältst, löscht Krypta sofort alles auf dem iPhone und dein Konto. Ein kurzes Tippen zeigt nur einen Hinweis."),
       ("Kostet Krypta etwas?", "Nein. Krypta ist kostenlos und enthält keine Werbung."),
       ("Gibt es Krypta für Android?", "Im Moment gibt es Krypta für iPhone und iPad."),
       ("Wie melde oder blockiere ich jemanden?", "Nachricht lange drücken → „Melden“. Kontakte meldest oder blockierst du in der Kontaktinfo. Wir prüfen jede Meldung innerhalb von 24 Stunden."),
       ("Wer steht hinter Krypta?", "Die Connexa GmbH in Sirnach, Schweiz. Fragen beantworten wir unter support@connexa-gmbh.ch.")],
  cta_h="Bereit?", cta="Krypta Chat gibt es kostenlos für iPhone.",
 ),
 "en": dict(
  title="Krypta Chat: secure messenger without a phone number",
  desc="Krypta Chat is an end-to-end encrypted messenger with no phone number, no trackers and no ads. Optionally disguised as a working calculator. Made by Connexa GmbH, Switzerland.",
  h1a="Secure messenger.", h1b="No phone number.",
  lead="End-to-end encrypted, no trackers, no ads. If you like, Krypta opens as a fully working calculator, and only your secret code opens your chats.",
  chips=["No ads", "No trackers", "Made in Switzerland"],
  how="How it works",
  cards=[("No phone number", "Krypta creates an anonymous ID, with no phone number, email or name. You add contacts by QR code or ID. Strangers can only send you a request that you have to accept."),
         ("A calculator, if you like", "During setup you can disguise Krypta as a calculator that really calculates. Your secret code followed by “=” opens your chats, and a separate erase code deletes everything if you ever need it. On the Home Screen the app is still called “Krypta Chat”."),
         ("Delivered without a trace", "Every message is end-to-end encrypted. The server deletes it as soon as your contact has received it. Disappearing messages, view once and password-protected messages decide how long something exists.")],
  feat_h="Everything a messenger needs",
  feats=["One-to-one and group chats", "Photos, videos, voice messages and files, encrypted", "Replies, reactions, editing, search, archive", "Notifications show who wrote, never the content", "Face ID and an additional vault password", "Emergency button and automatic erase", "Protection against screenshots and recordings", "Report and block contacts and messages"],
  sec_h="Verifiable security",
  sec="X3DH and Double Ratchet, XChaCha20-Poly1305, Argon2id. Safety numbers and key transparency show whether anyone has come between you. Krypta contains no analytics tools and no advertising. The servers are run by Google Firebase; content is stored there only in encrypted form and cannot be read by Google.",
  shots_h="A look inside",
  shot_alt=["Krypta chat list", "Encrypted chat", "Krypta disguised as a calculator", "The emergency button erases everything"],
  faq_h="FAQ",
  faq=[("Do I need a phone number or email address?", "No. Krypta creates an anonymous ID. You add contacts by QR code or ID; your address book is never read."),
       ("How does the calculator disguise work?", "It is optional. If you choose it during setup, Krypta opens as a working calculator. Your own secret code followed by “=” opens your chats, and a separate erase code deletes everything. You can turn the disguise off in Settings at any time."),
       ("Can anyone read my messages?", "No. Messages are end-to-end encrypted (X3DH, Double Ratchet, XChaCha20-Poly1305). Neither the server nor we can read them. The safety number lets you check that nobody is in between."),
       ("Where are my messages stored?", "Encrypted on your iPhones. The server deletes a message as soon as it has been delivered; messages that are never collected after 24 hours at the latest, attachments after 48 hours at the latest."),
       ("What happens if I delete the app?", "Your chats and your account are gone. After a reinstall, Krypta starts with a new setup. There is deliberately no cloud backup."),
       ("What does the emergency button do?", "If you hold it for 0.6 seconds, Krypta immediately erases everything on the iPhone and your account. A short tap only shows a hint."),
       ("Does Krypta cost anything?", "No. Krypta is free and contains no ads."),
       ("Is Krypta available for Android?", "Right now, Krypta is available for iPhone and iPad."),
       ("How do I report or block someone?", "Long-press a message → “Report”. You report or block contacts in Contact Info. We review every report within 24 hours."),
       ("Who is behind Krypta?", "Connexa GmbH in Sirnach, Switzerland. We answer questions at support@connexa-gmbh.ch.")],
  cta_h="Ready?", cta="Krypta Chat is free for iPhone.",
 ),
}

IMPRINT = dict(
 de=("Impressum", [("Anbieter", ["Connexa GmbH", "Wilerstrasse 82", "8370 Sirnach", "Schweiz"]),
                   ("Kontakt", ["E-Mail: support@connexa-gmbh.ch", "Datenschutz: privacy@connexa-gmbh.ch"]),
                   ("Unternehmens-Identifikationsnummer", ["UID: CHE-196.465.062"]),
                   ("App", ["Krypta Chat für iPhone, App Store: https://apps.apple.com/app/id6754332196"])]),
 en=("Imprint", [("Provider", ["Connexa GmbH", "Wilerstrasse 82", "8370 Sirnach", "Switzerland"]),
                 ("Contact", ["Email: support@connexa-gmbh.ch", "Privacy: privacy@connexa-gmbh.ch"]),
                 ("Company identification number", ["UID: CHE-196.465.062"]),
                 ("App", ["Krypta Chat for iPhone, App Store: https://apps.apple.com/app/id6754332196"])]),
)

# ---------------------------------------------------------------------------
# Datenschutzerklärung aus der App
# ---------------------------------------------------------------------------
xcs = json.load(open(os.path.join(REPO, "ios-native/Krypta/Resources/Localizable.xcstrings"), encoding="utf-8"))
PRIVACY = {l: xcs["strings"]["privacy.policy.body"]["localizations"][l]["stringUnit"]["value"] for l in LANGS}

def privacy_html(text):
    lines = text.split("\n")
    title = lines[0]
    out, in_list = [], False
    def close():
        nonlocal in_list
        if in_list:
            out.append("</ul>")
            in_list = False
    meta = []
    for ln in lines[1:]:
        s = ln.strip()
        if not s:
            close(); continue
        if re.match(r"^(Online|En ligne|En línea)\s?:", s):
            continue  # Die Seite ist selbst die Online-Fassung
        if not out and not re.match(r"^\d+\. ", s):
            meta.append(s); continue
        m = re.match(r"^(\d+)\. (.+)$", s)
        if m:
            close(); out.append(f'<h2 id="s{m.group(1)}">{esc(s)}</h2>'); continue
        if s.startswith("• "):
            if not in_list:
                out.append("<ul>"); in_list = True
            out.append(f"<li>{linkify(s[2:])}</li>"); continue
        close(); out.append(f"<p>{linkify(s)}</p>")
    close()
    return title, meta, "\n".join(out)

# ---------------------------------------------------------------------------
# Seitenrahmen
# ---------------------------------------------------------------------------
def head(lang, title, desc, path, alternates=None, extra=""):
    alt = ""
    if alternates:
        for l, p in alternates.items():
            alt += f'<link rel="alternate" hreflang="{l}" href="{BASE}{p}">\n'
        if "en" in alternates:
            alt += f'<link rel="alternate" hreflang="x-default" href="{BASE}{alternates["en"]}">\n'
    return f"""<!DOCTYPE html>
<html lang="{lang}">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>{esc(title)}</title>
<meta name="description" content="{esc(desc)}">
<meta name="apple-itunes-app" content="app-id={APP_ID}">
<link rel="canonical" href="{BASE}{path}">
{alt}<meta property="og:type" content="website">
<meta property="og:title" content="{esc(title)}">
<meta property="og:description" content="{esc(desc)}">
<meta property="og:url" content="{BASE}{path}">
<meta property="og:image" content="{BASE}shots/{'de' if lang == 'de' else 'en'}-1.jpg">
<meta name="twitter:card" content="summary_large_image">
<link rel="icon" type="image/png" href="favicon.png">
<link rel="apple-touch-icon" href="apple-touch-icon.png">
<link rel="stylesheet" href="style.css">
{extra}</head>
<body>
"""

def nav(lang, current=""):
    ui = UI[lang]
    home = "index.html" if lang == "de" else "en.html"
    return f"""<header class="nav"><div class="wrap">
<a class="brand" href="{home}"><img src="apple-touch-icon.png" alt="" width="32" height="32"><span>Krypta Chat</span></a>
<nav><a href="privacy{suffix(lang)}.html"{' aria-current="page"' if current == 'privacy' else ''}>{ui['privacy']}</a><a href="support{suffix(lang)}.html"{' aria-current="page"' if current == 'support' else ''}>{ui['support']}</a></nav>
</div></header>
"""

def footer(lang, page_kind):
    ui = UI[lang]
    # Sprachwahl: für Datenschutz und Support alle 7 Sprachen, sonst DE/EN
    if page_kind in ("privacy", "support", "privacy-android"):
        langs = ANDROID_LANGS if page_kind == "privacy-android" else LANGS
        target = lambda l: f"{page_kind}{suffix(l)}.html"
    else:
        langs = ["de", "en"]
        target = lambda l: ("index.html" if l == "de" else "en.html") if page_kind == "home" else "imprint.html"
    switch = " · ".join(f'<a href="{target(l)}" hreflang="{l}" lang="{l}"{" aria-current=\"true\"" if l == lang else ""}>{LANG_NAMES[l]}</a>' for l in langs)
    home = "index.html" if lang == "de" else "en.html"
    return f"""<footer class="foot"><div class="wrap">
<div class="links"><a href="{home}">Krypta Chat</a><a href="privacy{suffix(lang)}.html">{ui['privacy']}</a><a href="support{suffix(lang)}.html">{ui['support']}</a><a href="imprint.html">{ui['imprint']}</a></div>
<div class="langs" aria-label="{ui['lang']}">{switch}</div>
<p>© 2026 Connexa GmbH, Sirnach, Schweiz</p>
</div></footer>
</body>
</html>
"""

def store_button(lang, ct):
    return f'<a class="btn" href="{STORE(ct)}">{UI[lang]["get"]}</a>'

# ---------------------------------------------------------------------------
# Seiten
# ---------------------------------------------------------------------------
os.makedirs(OUT, exist_ok=True)
written = []
def write(name, content):
    open(os.path.join(OUT, name), "w", encoding="utf-8").write(content)
    written.append(name)

# Startseiten
for lang in ("de", "en"):
    L = LANDING[lang]
    path = "" if lang == "de" else "en.html"
    ld_app = {
        "@context": "https://schema.org", "@type": "SoftwareApplication",
        "name": "Krypta Chat", "operatingSystem": "iOS", "applicationCategory": "CommunicationApplication",
        "description": L["desc"], "url": BASE + path, "downloadUrl": f"https://apps.apple.com/app/id{APP_ID}",
        "offers": {"@type": "Offer", "price": "0", "priceCurrency": "CHF"},
        "publisher": {"@type": "Organization", "name": "Connexa GmbH", "address": {"@type": "PostalAddress", "streetAddress": "Wilerstrasse 82", "postalCode": "8370", "addressLocality": "Sirnach", "addressCountry": "CH"}},
        "image": BASE + "icon.png", "inLanguage": ["de", "en", "fr", "it", "es", "nl", "pt"],
    }
    ld_faq = {"@context": "https://schema.org", "@type": "FAQPage",
              "mainEntity": [{"@type": "Question", "name": q, "acceptedAnswer": {"@type": "Answer", "text": a}} for q, a in L["faq"]]}
    extra = ('<script type="application/ld+json">' + json.dumps(ld_app, ensure_ascii=False) + "</script>\n"
             '<script type="application/ld+json">' + json.dumps(ld_faq, ensure_ascii=False) + "</script>\n")
    body = head(lang, L["title"], L["desc"], path, {"de": "", "en": "en.html"}, extra) + nav(lang)
    body += f"""<main>
<section class="hero"><div class="wrap">
<img class="appicon" src="icon.png" alt="Krypta Chat" width="112" height="112">
<h1>{esc(L['h1a'])}<br><em>{esc(L['h1b'])}</em></h1>
<p class="lead">{esc(L['lead'])}</p>
<div class="chips">{''.join(f'<span>{esc(c)}</span>' for c in L['chips'])}</div>
<div class="actions">{store_button(lang, 'web')}<a class="btn ghost" href="#so">{esc(L['how'])}</a></div>
</div></section>
<section id="so" class="cards"><div class="wrap grid3">
{''.join(f'<article><h2>{esc(t)}</h2><p>{esc(p)}</p></article>' for t, p in L['cards'])}
</div></section>
<section class="shots"><div class="wrap">
<h2>{esc(L['shots_h'])}</h2>
<div class="strip">{''.join(f'<img src="shots/{lang}-{i + 1}.jpg" alt="{esc(a)}" width="600" height="1304" loading="lazy">' for i, a in enumerate(L['shot_alt']))}</div>
</div></section>
<section class="feats"><div class="wrap">
<h2>{esc(L['feat_h'])}</h2>
<ul>{''.join(f'<li>{esc(f)}</li>' for f in L['feats'])}</ul>
<h2>{esc(L['sec_h'])}</h2>
<p>{esc(L['sec'])}</p>
</div></section>
<section id="faq" class="faq"><div class="wrap">
<h2>{esc(L['faq_h'])}</h2>
{''.join(f'<details><summary>{esc(q)}</summary><p>{linkify(a)}</p></details>' for q, a in L['faq'])}
</div></section>
<section class="cta"><div class="wrap">
<h2>{esc(L['cta_h'])}</h2><p>{esc(L['cta'])}</p>{store_button(lang, 'web')}
</div></section>
</main>
"""
    body += footer(lang, "home")
    write("index.html" if lang == "de" else "en.html", body)

# Datenschutz (7 Sprachen, aus der App)
for lang in LANGS:
    title, meta, content = privacy_html(PRIVACY[lang])
    name = f"privacy{suffix(lang)}.html"
    desc = {"de": "Datenschutzerklärung der App Krypta Chat", "en": "Privacy policy of the Krypta Chat app"}.get(lang, title)
    body = head(lang, title, desc, name, {l: f"privacy{suffix(l)}.html" for l in LANGS}) + nav(lang, "privacy")
    body += f"""<main class="doc"><div class="wrap narrow">
<h1>{esc(title)}</h1>
{''.join(f'<p class="meta">{linkify(m)}</p>' for m in meta)}
{content}
</div></main>
"""
    body += footer(lang, "privacy")
    write(name, body)

# Datenschutz Android (7 Sprachen), wortgleich aus der Flutter-App
# (lib/l10n/app_xx.arb, Schlüssel privacyPolicyBody)
IOS_LINK = {"de": "Fassung für das iPhone", "en": "Version for iPhone", "fr": "Version pour iPhone", "it": "Versione per iPhone", "es": "Versión para iPhone", "nl": "Versie voor iPhone", "pt": "Versão para iPhone"}
for lang in ANDROID_LANGS:
    arb = json.load(open(os.path.join(REPO, "lib", "l10n", f"app_{lang}.arb"), encoding="utf-8"))
    title, meta, content = privacy_html(arb["privacyPolicyBody"])
    name = f"privacy-android{suffix(lang)}.html"
    body = head(lang, title, title, name, {l: f"privacy-android{suffix(l)}.html" for l in ANDROID_LANGS}) + nav(lang, "privacy")
    body += f"""<main class="doc"><div class="wrap narrow">
<h1>{esc(title)}</h1>
{''.join(f'<p class="meta">{linkify(m)}</p>' for m in meta)}
<p class="meta"><a href="privacy{suffix(lang)}.html">{esc(IOS_LINK[lang])}</a></p>
{content}
</div></main>
"""
    body += footer(lang, "privacy-android")
    write(name, body)

# Support (7 Sprachen)
for lang in LANGS:
    S = SUPPORT[lang]
    name = f"support{suffix(lang)}.html"
    home = "index.html" if lang == "de" else "en.html"
    body = head(lang, f"Krypta Chat: {S['title']}", S["intro"], name, {l: f"support{suffix(l)}.html" for l in LANGS}) + nav(lang, "support")
    body += f"""<main class="doc"><div class="wrap narrow">
<h1>Krypta Chat: {esc(S['title'])}</h1>
<p class="lead">{esc(S['intro'])}</p>
<h2>{esc(S['contact_h'])}</h2>
{''.join(f'<p>{linkify(c)}</p>' for c in S['contact'])}
<h2>{esc(S['report_h'])}</h2>
<ul>{''.join(f'<li>{esc(r)}</li>' for r in S['report'])}</ul>
<p>{esc(S['report_after'])}</p>
<h2>{esc(S['delete_h'])}</h2>
<p>{esc(S['delete'])}</p>
<h2>{esc(S['disguise_h'])}</h2>
<p>{esc(S['disguise'])}</p>
<p><a href="{home}#faq">{esc(S['more'])}</a></p>
</div></main>
"""
    body += footer(lang, "support")
    write(name, body)

# Impressum (DE und EN auf einer Seite)
body = head("de", "Impressum · Imprint · Krypta Chat", "Impressum der Connexa GmbH für Krypta Chat", "imprint.html") + nav("de")
body += '<main class="doc"><div class="wrap narrow">'
for lang in ("de", "en"):
    h, blocks = IMPRINT[lang]
    body += f'<section lang="{lang}"><h1>{h}</h1>' + "".join(f"<h2>{esc(t)}</h2><p>{'<br>'.join(linkify(x) for x in lines)}</p>" for t, lines in blocks) + "</section>"
body += "</div></main>\n" + footer("de", "imprint")
write("imprint.html", body)

# Einladungslink (app.html): die App teilt diesen Link. Auf dem iPhone geht es
# direkt in den App Store (Kampagne ct, Standard "invite"), auf Android in den
# Play Store, sobald PLAY_URL gesetzt ist; sonst eine Seite mit Store-Knopf.
# Nur eine Weiterleitung: keine Cookies, keine Zähler, nichts wird gespeichert.
PLAY_URL = ""  # nach dem Start auf Google Play: "https://play.google.com/store/apps/details?id=com.calcchat.ww"
APP_JS = """<script>
(function () {
  var q = new URLSearchParams(location.search);
  var ct = (q.get('ct') || 'invite').replace(/[^a-z0-9-]/gi, '').slice(0, 40) || 'invite';
  var ua = navigator.userAgent;
  var ios = /iPhone|iPad|iPod/.test(ua) || (navigator.platform === 'MacIntel' && navigator.maxTouchPoints > 1);
  var android = /Android/i.test(ua);
  var store = 'https://apps.apple.com/app/apple-store/id%(app)s?pt=%(pt)s&ct=' + ct + '&mt=8';
  var play = '%(play)s' ? '%(play)s&referrer=' + encodeURIComponent('utm_source=krypta&utm_campaign=' + ct) : '';
  if (ios) { location.replace(store); return; }
  if (android && play) { location.replace(play); return; }
  document.getElementById('as').href = store;
  if (play) { var p = document.getElementById('gp'); p.href = play; p.hidden = false; }
  else if (android) { document.getElementById('soon').hidden = false; }
  if (!/^de/i.test(navigator.language || '')) {
    document.documentElement.lang = 'en';
    document.querySelectorAll('[data-en]').forEach(function (e) { e.textContent = e.getAttribute('data-en'); });
  }
})();
</script>
""" % {"app": APP_ID, "pt": PT, "play": PLAY_URL}
body = head("de", "Krypta Chat laden", "Krypta Chat: Ende-zu-Ende-verschlüsselt, ohne Telefonnummer.", "app.html", extra='<meta name="robots" content="noindex">\n') + nav("de")
body += f"""<main><section class="hero"><div class="wrap">
<img class="appicon" src="icon.png" alt="Krypta Chat" width="112" height="112">
<h1>Krypta Chat</h1>
<p class="lead" data-en="End-to-end encrypted, no phone number. Disguised as a calculator.">Ende-zu-Ende-verschlüsselt, ohne Telefonnummer. Getarnt als Rechner.</p>
<div class="actions"><a class="btn" id="as" href="{STORE('invite')}" data-en="Download on the App Store">Im App Store laden</a><a class="btn ghost" id="gp" href="#" hidden data-en="Get it on Google Play">Bei Google Play laden</a></div>
<p class="meta" id="soon" hidden data-en="The Android version is coming soon.">Die Android-Version folgt in Kürze.</p>
</div></section></main>
{APP_JS}"""
body += footer("de", "home")
write("app.html", body)

# Konto löschen (für Google Play: Löschung auch ohne App beantragen), DE und EN
DELETE = {
 "de": ("Krypta Chat: Konto und Daten löschen", [
   ("In der App", ["iPhone: Einstellungen → „Alles löschen“. Android: Einstellungen → „Konto & Daten löschen“. Gelöscht werden sofort alle Daten auf dem Gerät und dein Konto auf dem Server: anonyme Kennung, öffentliche Schlüssel und Push-Token. Nachrichten liegen ohnehin nur bis zur Zustellung auf dem Server, höchstens 24 Stunden."]),
   ("Ohne die App", ["Schreib an privacy@connexa-gmbh.ch mit dem Betreff „Konto löschen“ und deiner Krypta-Kennung (Einstellungen → Kennung). Wir löschen das Konto und die zugehörigen Daten innerhalb von 30 Tagen und bestätigen dir das. Weil Krypta keine Namen, E-Mail-Adressen oder Telefonnummern kennt, können wir ein Konto nur über seine Kennung finden."]),
   ("Was bleibt", ["Nichts auf unseren Servern. Meldungen, die du uns per E-Mail geschickt hast, bewahren wir höchstens 12 Monate auf."]),
 ]),
 "en": ("Krypta Chat: Delete account and data", [
   ("In the app", ["iPhone: Settings → \u201cErase Everything\u201d. Android: Settings → \u201cDelete Account & Data\u201d. This immediately deletes all data on the device and your account on the server: anonymous ID, public keys and push token. Messages stay on the server only until delivery anyway, at most 24 hours."]),
   ("Without the app", ["Email privacy@connexa-gmbh.ch with the subject \u201cDelete account\u201d and your Krypta ID (Settings → ID). We delete the account and its data within 30 days and confirm it to you. Because Krypta knows no names, email addresses or phone numbers, we can only find an account by its ID."]),
   ("What remains", ["Nothing on our servers. Reports you sent us by email are kept for at most 12 months."]),
 ]),
}
body = head("de", "Krypta Chat: Konto löschen · Delete account", "Konto und Daten von Krypta Chat löschen, auch ohne die App", "delete-account.html") + nav("de")
body += '<main class="doc"><div class="wrap narrow">'
for lang in ("de", "en"):
    h, blocks = DELETE[lang]
    body += f'<section lang="{lang}"><h1>{esc(h)}</h1>' + "".join(f"<h2>{esc(t)}</h2>" + "".join(f"<p>{linkify(x)}</p>" for x in lines) for t, lines in blocks) + "</section>"
body += "</div></main>\n" + footer("de", "imprint")
write("delete-account.html", body)

# sitemap.xml
urls = [""] + ["en.html"] + [f"privacy{suffix(l)}.html" for l in LANGS] + [f"support{suffix(l)}.html" for l in LANGS] + [f"privacy-android{suffix(l)}.html" for l in ANDROID_LANGS] + ["imprint.html", "delete-account.html"]
sm = '<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n'
sm += "".join(f"  <url><loc>{BASE}{u}</loc><lastmod>{UPDATED}</lastmod></url>\n" for u in urls)
sm += "</urlset>\n"
write("sitemap.xml", sm)
write(".nojekyll", "")

CSS = r"""
[hidden] { display: none !important; }
:root { --bg:#050705; --panel:#0c120c; --line:#1b261b; --text:#eef3ee; --muted:#9aa79a; --acc:#b2fb92; --acc-ink:#0b1a07; }
* { box-sizing:border-box; }
html { -webkit-text-size-adjust:100%; }
body { margin:0; background:radial-gradient(120% 60% at 50% 0%, #0f2210 0%, var(--bg) 55%) no-repeat, var(--bg); color:var(--text);
  font:17px/1.55 -apple-system, BlinkMacSystemFont, "SF Pro Text", "Helvetica Neue", Arial, sans-serif; }
a { color:var(--acc); }
.wrap { max-width:1080px; margin:0 auto; padding:0 22px; }
.narrow { max-width:760px; }
.nav { position:sticky; top:0; backdrop-filter:saturate(1.4) blur(14px); background:rgba(5,7,5,.72); border-bottom:1px solid var(--line); z-index:2; }
.nav .wrap { display:flex; align-items:center; justify-content:space-between; height:58px; }
.brand { display:flex; align-items:center; gap:10px; color:var(--text); text-decoration:none; font-weight:650; }
.brand img { border-radius:8px; }
.nav nav a { color:var(--muted); text-decoration:none; margin-left:20px; font-size:15px; }
.nav nav a[aria-current] , .nav nav a:hover { color:var(--text); }
.hero { text-align:center; padding:72px 0 40px; }
.appicon { border-radius:26px; box-shadow:0 18px 60px rgba(178,251,146,.18); }
h1 { font-size:clamp(38px, 6.4vw, 68px); line-height:1.04; letter-spacing:-.03em; margin:26px 0 18px; font-weight:800; }
h1 em { font-style:normal; color:var(--acc); }
.lead { font-size:clamp(18px, 2.2vw, 21px); color:#c5ccc5; max-width:720px; margin:0 auto 22px; }
.chips { display:flex; gap:10px; justify-content:center; flex-wrap:wrap; margin-bottom:28px; }
.chips span { border:1px solid var(--line); background:rgba(255,255,255,.04); color:var(--acc); padding:6px 14px; border-radius:999px; font-weight:600; font-size:15px; }
.actions { display:flex; gap:12px; justify-content:center; flex-wrap:wrap; }
.btn { display:inline-block; background:var(--acc); color:var(--acc-ink); font-weight:700; text-decoration:none; padding:13px 22px; border-radius:14px; }
.btn.ghost { background:transparent; color:var(--text); border:1px solid var(--line); }
section h2 { font-size:clamp(24px, 3vw, 32px); letter-spacing:-.02em; margin:0 0 14px; }
.cards { padding:40px 0; }
.grid3 { display:grid; grid-template-columns:repeat(3, 1fr); gap:18px; }
.grid3 article { background:var(--panel); border:1px solid var(--line); border-radius:20px; padding:24px; }
.grid3 h2 { font-size:21px; margin-bottom:8px; color:var(--acc); }
.grid3 p { margin:0; color:#c9d0c9; }
.shots { padding:36px 0; }
.strip { display:grid; grid-template-columns:repeat(4, 1fr); gap:16px; }
.strip img { width:100%; height:auto; border-radius:22px; border:1px solid var(--line); background:#000; }
.feats { padding:36px 0; }
.feats ul { columns:2; column-gap:40px; padding-left:20px; margin:0 0 34px; }
.feats li { margin:0 0 8px; break-inside:avoid; }
.feats p { color:#c9d0c9; max-width:820px; }
.faq { padding:36px 0; }
details { border-top:1px solid var(--line); padding:14px 0; }
details:last-of-type { border-bottom:1px solid var(--line); }
summary { cursor:pointer; font-weight:650; font-size:18px; }
details p { color:#c9d0c9; margin:10px 0 0; }
.cta { text-align:center; padding:54px 0 70px; }
.cta p { color:var(--muted); }
.doc { padding:40px 0 60px; }
.doc h1 { font-size:clamp(30px, 4.4vw, 42px); margin-top:0; }
.doc h2 { font-size:21px; margin:30px 0 8px; }
.doc p, .doc li { color:#d3d9d3; }
.doc .meta { color:var(--muted); margin:0 0 4px; }
.doc section + section { margin-top:56px; padding-top:30px; border-top:1px solid var(--line); }
.foot { border-top:1px solid var(--line); padding:28px 0 40px; color:var(--muted); font-size:14px; }
.foot .links a { color:var(--text); margin-right:18px; text-decoration:none; }
.foot .langs { margin:12px 0; }
.foot .langs a { color:var(--muted); text-decoration:none; }
.foot .langs a[aria-current] { color:var(--acc); }
@media (max-width:860px) { .grid3 { grid-template-columns:1fr; } .strip { grid-template-columns:repeat(2, 1fr); } .feats ul { columns:1; } }
"""
write("style.css", CSS.strip() + "\n")

README = f"""# krypta-site

Webseite von **Krypta Chat** (iOS, Connexa GmbH): {BASE}

Statische Seiten für GitHub Pages (Branch `main`, Ordner `/`).

- `index.html`, `en.html`: Startseite DE/EN mit häufigen Fragen
- `privacy*.html`: Datenschutzerklärung in 7 Sprachen. **Nicht von Hand ändern.**
  Der Text kommt wortgleich aus der App (`ios-native/Krypta/Resources/Localizable.xcstrings`,
  Schlüssel `privacy.policy.body`, Repo `Marco-P-Keller/krypta`). App Store Connect verlinkt hierher.
- `support*.html`: Hilfe, Melden/Blockieren, Konto löschen (7 Sprachen). App Store Connect verlinkt hierher.
- `imprint.html`: Impressum

Die Seiten erzeugt ein Skript aus dem Krypta-Repo; geänderte Texte zuerst dort anpassen.
Die Verfügbarkeit prüft `.github/workflows/check.yml` täglich.
"""
write("README.md", README)

os.makedirs(os.path.join(OUT, ".github/workflows"), exist_ok=True)
CHECK = """name: Erreichbarkeit
on:
  schedule:
    - cron: "17 6 * * *"
  workflow_dispatch: {}
permissions:
  contents: read
jobs:
  check:
    runs-on: ubuntu-latest
    steps:
      - name: Seiten abrufen
        run: |
          set -u
          base="%s"
          fail=0
          for p in "" en.html privacy.html privacy-en.html privacy-fr.html privacy-it.html privacy-es.html privacy-nl.html privacy-pt.html support.html support-en.html imprint.html; do
            code=$(curl -s -o /dev/null -w '%%{http_code}' --retry 3 --retry-delay 20 "$base$p")
            echo "$code $base$p"
            [ "$code" = "200" ] || fail=1
          done
          if [ "$fail" = 1 ]; then
            echo "::error::Mindestens eine Seite ist nicht erreichbar. App Store Connect verlinkt auf Datenschutz und Support."
            exit 1
          fi
""" % BASE
open(os.path.join(OUT, ".github/workflows/check.yml"), "w", encoding="utf-8").write(CHECK)
written.append(".github/workflows/check.yml")
print("\n".join(sorted(written)))
