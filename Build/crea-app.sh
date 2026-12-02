#!/bin/bash
# Compila Dictator (SwiftPM, release) e impacchetta Dictator.app (agent: niente Dock).
# Sul Mac: bash Build/crea-app.sh
set -e
cd "$(dirname "$0")/.."
swift build -c release
BIN=".build/release/Dictator"
APP="Dictator.app/Contents"
rm -rf Dictator.app
mkdir -p "$APP/MacOS" "$APP/Resources"
cp "$BIN" "$APP/MacOS/Dictator"
cp Resources/Info.plist "$APP/"
echo -n "APPL????" > "$APP/../PkgInfo"
if [ -f vendor/whisper.cpp/build/bin/whisper-cli ]; then
  cp vendor/whisper.cpp/build/bin/whisper-cli "$APP/Resources/"
  echo "whisper-cli impacchettato."
else
  echo "ATTENZIONE: whisper-cli non trovato, lancia prima scripts/setup-whisper.sh"
fi
if [ -f assets/Logo/logo.gif ]; then
  cp assets/Logo/logo.gif "$APP/Resources/"
  echo "logo.gif impacchettato."
fi
codesign -s - -f "$APP/MacOS/Dictator" 2>/dev/null || true
echo "OK: $(pwd)/Dictator.app — trascinala in Applicazioni, poi primo avvio con click destro → Apri."
