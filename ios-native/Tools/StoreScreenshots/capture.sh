#!/bin/zsh
# Rohbilder für die App-Store-Screenshots aufnehmen (iPhone 6,9", 1320×2868).
#
#   ios-native/Tools/StoreScreenshots/capture.sh [Simulator-UDID] [de en …]
#
# Fährt StoreScreenshotsUITests im Demo-Modus `-KryptaStore` ab (nur
# ausgedachte Personen, kein Netz) und legt die PNGs in
# ios-native/build/store-raw/<sprache>-<szene>.png ab. Danach: compose.py.
set -euo pipefail
cd "${0:a:h}/../.."
SIM=${1:-$(xcrun simctl list devices available | grep -m1 "iPhone 17 Pro Max" | grep -oE '[0-9A-F-]{36}')}
shift || true
LANGS=(${@:-de en})
OUT="$PWD/build/store-raw"
mkdir -p "$OUT"
xcodegen generate >/dev/null

for lang in $LANGS; do
  locale=$([[ $lang == de ]] && echo de_DE || echo en_US)
  # Sprache und Format des ganzen Simulators (Statusleiste, Zahlen im Rechner).
  xcrun simctl shutdown "$SIM" 2>/dev/null || true
  xcrun simctl spawn "$SIM" defaults write -g AppleLanguages -array "$lang" 2>/dev/null || true
  xcrun simctl boot "$SIM"
  xcrun simctl bootstatus "$SIM" -b >/dev/null
  xcrun simctl spawn "$SIM" defaults write -g AppleLanguages -array "$lang"
  xcrun simctl spawn "$SIM" defaults write -g AppleLocale "$locale"
  xcrun simctl shutdown "$SIM"; xcrun simctl boot "$SIM"; xcrun simctl bootstatus "$SIM" -b >/dev/null
  xcrun simctl ui "$SIM" appearance dark
  # Notfallknopf ganz unten rechts: auf den meisten Bildern ausserhalb des Ausschnitts.
  xcrun simctl spawn "$SIM" defaults write com.calcchat.ww emergency.y -float 0.93
  xcrun simctl status_bar "$SIM" override --time "$(date +%H:%M)" --dataNetwork wifi --wifiMode active \
    --wifiBars 3 --cellularMode active --cellularBars 4 --batteryState charged --batteryLevel 100 --operatorName ""
  TEST_RUNNER_KRYPTA_SHOTS="$OUT" TEST_RUNNER_STORE_LANG="$lang" xcodebuild -project Krypta.xcodeproj -scheme Krypta \
    -destination "id=$SIM" -derivedDataPath build/dd-test -only-testing:KryptaUITests/StoreScreenshotsUITests test \
    > "build/store-$lang.log" 2>&1 || { grep -E "error:|failed" "build/store-$lang.log" | head; exit 1; }
  echo "✓ $lang"
done
ls "$OUT"
