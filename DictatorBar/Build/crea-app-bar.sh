#!/bin/bash
# Compila DictatorBar (fork da menu bar) e impacchetta DictatorBar.app.
# Sul Mac: bash DictatorBar/Build/crea-app-bar.sh
set -e
cd "$(dirname "$0")/.."
swift build -c release
BIN=".build/release/DictatorBar"
APP="DictatorBar.app/Contents"
rm -rf DictatorBar.app
mkdir -p "$APP/MacOS" "$APP/Resources"
cp "$BIN" "$APP/MacOS/DictatorBar"
cp Resources/Info.plist "$APP/"
echo -n "APPL????" > "$APP/../PkgInfo"
if [ -f ../vendor/whisper.cpp/build/bin/whisper-cli ]; then
  cp ../vendor/whisper.cpp/build/bin/whisper-cli "$APP/Resources/"
  echo "whisper-cli impacchettato."
else
  echo "ATTENZIONE: whisper-cli non trovato, lancia prima scripts/setup-whisper.sh dalla root del repo"
fi
for g in logo-apertura.gif logo-ascolto.gif logo-lavoro.gif; do
  if [ -f ../assets/Logo/$g ]; then cp ../assets/Logo/$g "$APP/Resources/"; echo "$g impacchettato."
  else echo "ATTENZIONE: manca ../assets/Logo/$g"; fi
done
codesign -s - -f "$APP/MacOS/DictatorBar" 2>/dev/null || true
echo "OK: $(pwd)/DictatorBar.app — trascinala in Applicazioni, primo avvio con click destro → Apri."
