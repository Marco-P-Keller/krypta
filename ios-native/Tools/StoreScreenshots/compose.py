#!/usr/bin/env python3
"""App-Store-Screenshots aus den Rohbildern gestalten (iPhone 6,9", 1320x2868).

    python3 ios-native/Tools/StoreScreenshots/compose.py            # alles
    python3 ios-native/Tools/StoreScreenshots/compose.py A de       # eine Variante, eine Sprache

Rohbilder: ios-native/build/store-raw/<sprache>-<szene>.png (capture.sh).
Ausgabe:   ios-native/build/store-shots/<Variante>/<sprache>/NN.jpg
           (JPEG ohne Transparenz, wie App Store Connect es verlangt).

Varianten für die Produktseitenoptimierung (A/B-Test in App Store Connect):
  A  Messenger zuerst (Original)   B  Rechner-Tarnung zuerst (Testvariante)

Regeln für die Texte (App Review 2.3, 2.3.7): nur, was die App wirklich kann;
keine Superlative wie „sicherster"; keine fremden Marken.
"""
import base64
import pathlib
import subprocess
import sys
import tempfile

ROOT = pathlib.Path(__file__).resolve().parents[2]
RAW = ROOT / "build" / "store-raw"
OUT = ROOT / "build" / "store-shots"
CHROME = "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
W, H = 1320, 2868

THEMES = {
    "A": dict(hi="#B2FB92", glow="rgba(178,251,146,.30)", top="#0f2210"),
    "B": dict(hi="#FF9F0A", glow="rgba(255,159,10,.28)", top="#2a1904"),
}

TEXT = {
    "de": {
        "list": ("Privat chatten.", "Ohne Telefonnummer.", None, ["Keine Werbung", "Keine Tracker", "Aus der Schweiz"]),
        "chat": ("Nur ihr zwei", "könnt es lesen.", "Ende-zu-Ende-verschlüsselt, jede Nachricht mit eigenem Schlüssel.", None),
        "options": ("Du bestimmst,", "wie lange es bleibt.", "Löschfrist, einmal ansehen, Passwortschutz.", None),
        "calc": ("Sieht aus wie", "ein Rechner.", "Erst dein Geheimcode öffnet die Chats.", None),
        "contact": ("Prüf, mit wem", "du schreibst.", "Sicherheitsnummer und Key Transparency.", None),
        "qr": ("Kontakte per", "QR-Code.", "Ohne Telefonnummer, E-Mail oder Adressbuch.", None),
        "security": ("Sicherheit, die", "du prüfen kannst.", "X3DH, Double Ratchet, XChaCha20-Poly1305.", None),
        "emergency": ("Ein Griff.", "Alles gelöscht.", "Notfallknopf, Löschcode und automatisches Löschen.", None),
        "others": "Was andere sehen", "you": "Was du siehst",
    },
    "en": {
        "list": ("Private chats.", "No phone number.", None, ["No ads", "No trackers", "Made in Switzerland"]),
        "chat": ("Only you two", "can read it.", "End-to-end encrypted, a fresh key for every message.", None),
        "options": ("You decide", "how long it lasts.", "Disappearing, view once, password-locked.", None),
        "calc": ("Looks like a", "calculator.", "Only your secret code opens your chats.", None),
        "contact": ("Know who", "you're talking to.", "Safety numbers and key transparency.", None),
        "qr": ("Add contacts", "by QR code.", "No phone number, email or address book.", None),
        "security": ("Security you", "can verify.", "X3DH, Double Ratchet, XChaCha20-Poly1305.", None),
        "emergency": ("One press.", "Everything erased.", "Emergency button, erase code and auto-erase.", None),
        "others": "What others see", "you": "What you see",
    },
}

ORDER = {
    "A": ["list", "chat", "options", "calc", "contact", "qr", "emergency", "security"],
    "B": ["calc", "list", "emergency", "chat", "options", "contact", "qr", "security"],
}

CSS = """
* { margin:0; padding:0; box-sizing:border-box; }
html, body { width:%(W)dpx; height:%(H)dpx; overflow:hidden; background:#000; }
body { font-family: -apple-system, "SF Pro Display", system-ui, sans-serif; -webkit-font-smoothing:antialiased;
       color:#fff; position:relative; }
.bg { position:absolute; inset:0;
      background: radial-gradient(110%% 55%% at 50%% 0%%, %(top)s 0%%, #060706 60%%, #000 100%%); }
.glow { position:absolute; left:50%%; top:1150px; width:1300px; height:1300px; transform:translateX(-50%%);
        background: radial-gradient(closest-side, %(glow)s, transparent); filter: blur(30px); }
.head { position:absolute; left:0; right:0; top:200px; text-align:center; padding:0 80px; }
h1 { font-size:132px; line-height:1.02; font-weight:800; letter-spacing:-0.035em; }
h1 em { font-style:normal; color:%(hi)s; display:block; }
.sub { margin-top:40px; font-size:50px; line-height:1.28; color:#B9BDB8; font-weight:500; letter-spacing:-0.01em; }
.chips { margin-top:44px; display:flex; gap:22px; justify-content:center; flex-wrap:wrap; }
.chip { font-size:42px; font-weight:700; padding:18px 34px; border-radius:999px;
        background:rgba(255,255,255,.08); color:%(hi)s; border:2px solid rgba(255,255,255,.10); }
.phone { position:absolute; left:50%%; transform:translateX(-50%%); padding:20px; border-radius:150px;
         background:linear-gradient(160deg,#3a3d3a,#151615 40%%,#0b0b0b); box-shadow: 0 60px 120px rgba(0,0,0,.7),
         0 0 0 2px rgba(255,255,255,.08) inset; }
.phone img { display:block; border-radius:130px; }
.ring { position:absolute; border-radius:50%%; border:12px solid %(hi)s; box-shadow:0 0 60px %(glow)s; }
.label { position:absolute; font-size:46px; font-weight:700; text-align:center; width:600px; }
"""


def data_url(path):
    return "data:image/png;base64," + base64.b64encode(path.read_bytes()).decode()


def headline_size(*lines):
    """Grösste Schrift, bei der die längste Zeile auf eine Zeile passt."""
    longest = max(len(line) for line in lines)
    return min(132, int(1160 / (0.56 * longest)))


def head(t, lang, scene):
    a, b, sub, chips = TEXT[lang][scene]
    html = f'<div class="head"><h1 style="font-size:{headline_size(a, b)}px">{a}<em>{b}</em></h1>'
    if sub:
        html += f'<p class="sub">{sub}</p>'
    if chips:
        html += '<div class="chips">' + "".join(f'<span class="chip">{c}</span>' for c in chips) + "</div>"
    return html + "</div>"


def phone(raw, width, top, extra=""):
    return f'<div class="phone" style="top:{top}px;{extra}"><img src="{data_url(raw)}" style="width:{width}px"></div>'


def slide(variant, lang, scene):
    t = THEMES[variant]
    css = CSS % dict(W=W, H=H, **t)
    has_chips = TEXT[lang][scene][3] is not None
    top = 780
    raw_name = "list" if scene == "emergency" else scene
    raw = RAW / f"{lang}-{raw_name}.png"
    body = head(t, lang, scene)
    if scene == "calc":
        # Zwei Geräte: was andere sehen, was du siehst.
        w = 560
        body += phone(raw, w, 880, "left:350px;transform:translateX(-50%) rotate(-6deg);")
        body += phone(RAW / f"{lang}-list.png", w, 900, "left:970px;transform:translateX(-50%) rotate(6deg);")
        body += f'<div class="label" style="left:50px;top:2240px;color:#fff">{TEXT[lang]["others"]}</div>'
        body += f'<div class="label" style="left:670px;top:2260px;color:{t["hi"]}">{TEXT[lang]["you"]}</div>'
    elif scene == "emergency":
        # Das ganze Telefon, damit der Notfallknopf unten zu sehen ist, und
        # ein Ring um ihn (Position per Pixelsuche im Rohbild).
        w = 800
        top = 760
        body += phone(raw, w, top)
        found = subprocess.run(["swift", str(pathlib.Path(__file__).with_name("find_red.swift")), str(raw)],
                               capture_output=True, text=True).stdout.split()
        if len(found) == 2:
            scale = w / 1320
            cx = W / 2 - w / 2 + int(found[0]) * scale
            cy = top + 20 + int(found[1]) * scale
            r = 95
            body += f'<div class="ring" style="left:{cx - r}px;top:{cy - r}px;width:{2 * r}px;height:{2 * r}px"></div>'
    else:
        w = 1000
        body += phone(raw, w, top)
    return f"<!doctype html><html><head><meta charset='utf-8'><style>{css}</style></head><body><div class='bg'></div><div class='glow'></div>{body}</body></html>"


def render(html, out_jpg):
    with tempfile.TemporaryDirectory() as tmp:
        page = pathlib.Path(tmp) / "slide.html"
        png = pathlib.Path(tmp) / "slide.png"
        page.write_text(html, encoding="utf-8")
        subprocess.run([CHROME, "--headless=new", "--disable-gpu", "--hide-scrollbars", "--force-device-scale-factor=1",
                        f"--window-size={W},{H}", f"--screenshot={png}", page.as_uri()],
                       check=True, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        out_jpg.parent.mkdir(parents=True, exist_ok=True)
        subprocess.run(["sips", "-s", "format", "jpeg", "-s", "formatOptions", "92", str(png), "--out", str(out_jpg)],
                       check=True, stdout=subprocess.DEVNULL)


def main(argv):
    variants = [argv[0]] if argv else list(ORDER)
    langs = [argv[1]] if len(argv) > 1 else list(TEXT)
    for v in variants:
        for lang in langs:
            for i, scene in enumerate(ORDER[v], 1):
                out = OUT / v / lang / f"{i:02d}-{scene}.jpg"
                render(slide(v, lang, scene), out)
                print(out.relative_to(ROOT))


if __name__ == "__main__":
    main(sys.argv[1:])
