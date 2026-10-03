#!/usr/bin/env bash
# ─────────────────────────────────────────────────────────────────────────────
# App-Review-Sperre: nichts in die App, was Apple als versteckte Funktion
# wertet (Guideline 2.3.1) oder was dieses Konto nicht anbieten darf.
#
# Anlass: Krypta 5.0.0 (112) wurde am 02.10.2026 abgelehnt, Guideline
# 2.3.1(a) „hidden features … cryptocurrency wallet functionality", mit
# „Extended Review" und dem Hinweis, dass Wiederholungen zur Sperre des
# Developer-Accounts führen. Eine Krypto-Wallet war in der App, stand aber
# weder in der Store-Beschreibung noch in den Review-Notizen. Zusätzlich
# dürfen Wallets nur Organisationen anbieten (Guideline 3.1.5(b)).
#
# Diese Prüfung schlägt fehl, sobald Krypto-/Wallet-Begriffe auftauchen:
#   --source          im Quelltext der Apps (Swift, Dart, Übersetzungen,
#                     Abhängigkeiten)
#   --bundle <Pfad>   im fertigen Build: .app, .xcarchive oder .ipa
#                     (Programmdateien, Erweiterungen, Übersetzungen)
#
# Ohne Argumente: --source.
#
# Läuft automatisch bei jedem Release-Build/Archiv der nativen App
# (ios-native/project.yml), in der CI (ios-native.yml, ios-testflight.yml)
# und in scripts/pre_release_check.sh. Nicht abschalten, nicht umgehen.
# Wer eine neue Funktion braucht, die hier anschlägt: erst klären, ob Apple
# sie für dieses Konto zulässt, und sie in Store-Beschreibung und
# Review-Notizen aufnehmen (siehe CLAUDE.md, „App Review").
# ─────────────────────────────────────────────────────────────────────────────

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# Verbotene Begriffe (erweiterte RegEx, Groß-/Kleinschreibung egal).
FORBIDDEN='bitcoin|\bbtc\b|satoshi|\bsats\b|blockchain|mempool\.space|blockstream|esplora|secp256k1|\bbip-?(32|39|44|49|84|86|143)\b|bech32|segwit|\b[xyz]pub[0-9a-z]|seed ?phrase|recovery ?phrase|wiederherstellungsw|zwölf wörter|mnemonic|wallet|ethereum|litecoin|dogecoin|monero|solana|stablecoin|tether|\busd[tc]\b|cryptocurrenc|crypto[ -]?currenc|crypto[ -]?wallet|kryptow[aä]hrung|krypto[ -]?wallet|\bweb3\b|walletconnect|metamask|\bnfts?\b|coinbase|binance|lightning ?network'

# Bekannte, harmlose Treffer in fremdem Code. Jede Zeile: RegEx auf die
# Trefferzeile. Nur mit Begründung ergänzen.
ALLOW=(
  # BoringSSL (über gRPC/Firebase) führt die Kurve in seiner Namensliste.
  'secp256k1$'
)

hits=0

report() { # $1 = Herkunft, stdin = Trefferzeilen
  local origin="$1" line filtered
  while IFS= read -r line; do
    filtered="$line"
    for allow in "${ALLOW[@]}"; do
      if printf '%s' "$line" | grep -Eiq -- "$allow"; then filtered=""; break; fi
    done
    [ -z "$filtered" ] && continue
    printf '  ✗ %s: %s\n' "$origin" "${line:0:200}"
    hits=$((hits + 1))
  done
}

scan_source() {
  echo "▸ Quelltext"
  local paths=(
    ios-native/Krypta ios-native/KryptaNotifications ios-native/Shared
    ios-native/KryptaCore/Sources ios-native/KryptaCore/Package.swift ios-native/project.yml
    lib ios/Runner pubspec.yaml
  )
  local existing=()
  for p in "${paths[@]}"; do [ -e "$ROOT/$p" ] && existing+=("$p"); done
  # Prozess-Ersetzung statt Pipe: sonst zählt `report` in einer Subshell.
  report "Quelle" < <(cd "$ROOT" && grep -rEIin \
      --include='*.swift' --include='*.dart' --include='*.xcstrings' --include='*.strings' \
      --include='*.arb' --include='*.plist' --include='*.yml' --include='*.yaml' \
      --include='*.h' --include='*.c' --include='*.m' --include='*.json' \
      -- "$FORBIDDEN" "${existing[@]}" 2>/dev/null || true)
}

scan_bundle() {
  local target="$1" work app
  work="$(mktemp -d)"
  trap 'rm -rf "$work"' RETURN
  case "$target" in
    *.ipa)
      unzip -q "$target" -d "$work"
      app="$(find "$work/Payload" -maxdepth 1 -name '*.app' | head -1)" ;;
    *.xcarchive)
      app="$(find "$target/Products/Applications" -maxdepth 1 -name '*.app' | head -1)" ;;
    *)
      app="$target" ;;
  esac
  if [ -z "$app" ] || [ ! -d "$app" ]; then
    echo "  ✗ Kein .app-Bundle gefunden in $target"
    hits=$((hits + 1))
    return
  fi
  echo "▸ Build: $app"

  # Programmdateien: App und Erweiterungen. Fremde Frameworks, die als
  # eigene .framework daneben liegen, prüfen wir nicht (Apple-/Google-Code).
  local bin
  while IFS= read -r bin; do
    report "${bin#"$app"/}" < <(strings -a "$bin" | grep -Ei -- "$FORBIDDEN" | sort -u || true)
  done < <(
    {
      echo "$app/$(/usr/libexec/PlistBuddy -c 'Print :CFBundleExecutable' "$app/Info.plist" 2>/dev/null || basename "$app" .app)"
      find "$app/PlugIns" -maxdepth 1 -name '*.appex' 2>/dev/null | while read -r ext; do
        echo "$ext/$(/usr/libexec/PlistBuddy -c 'Print :CFBundleExecutable' "$ext/Info.plist" 2>/dev/null || basename "$ext" .appex)"
      done
    } | while read -r f; do [ -f "$f" ] && echo "$f"; done
  )

  # Übersetzungen und Info.plist (binäre Plists erst lesbar machen).
  local f
  while IFS= read -r f; do
    report "${f#"$app"/}" < <({ plutil -convert json -o - "$f" 2>/dev/null || cat "$f"; } \
      | grep -Eio -- ".{0,60}($FORBIDDEN).{0,60}" | sort -u || true)
  done < <(find "$app" \( -name '*.strings' -o -name '*.stringsdict' -o -name 'Info.plist' \) -not -path '*/_CodeSignature/*' -not -path '*.framework/*')
}

mode_source=0
bundles=()
if [ $# -eq 0 ]; then mode_source=1; fi
while [ $# -gt 0 ]; do
  case "$1" in
    --source) mode_source=1 ;;
    --bundle) shift; bundles+=("${1:?--bundle braucht einen Pfad}") ;;
    -h|--help) sed -n '2,26p' "$0"; exit 0 ;;
    *) echo "Unbekannt: $1" >&2; exit 2 ;;
  esac
  shift
done

echo "App-Review-Sperre (Guideline 2.3.1 / 3.1.5): keine Krypto-/Wallet-Funktionen"
[ "$mode_source" = 1 ] && scan_source
for b in ${bundles[@]+"${bundles[@]}"}; do scan_bundle "$b"; done

if [ "$hits" -gt 0 ]; then
  cat >&2 <<EOF

✗ App-Review-Sperre: $hits Treffer. Dieser Build darf NICHT zu Apple.
  Krypto-/Wallet-Funktionen führten am 02.10.2026 zur Ablehnung nach
  Guideline 2.3.1(a) mit Androhung der Account-Sperre. Entfernen, nicht
  verstecken. Details: CLAUDE.md, Abschnitt „App Review".
EOF
  exit 1
fi
echo "✓ Keine Treffer."
