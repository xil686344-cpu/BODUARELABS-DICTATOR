#!/bin/bash
# Compila whisper.cpp (whisper-cli) per Catalina x86_64. Serve: git + make + clang (Xcode/CLT).
set -e
cd "$(dirname "$0")/.."
if [ ! -d vendor/whisper.cpp ]; then
  git clone https://github.com/ggerganov/whisper.cpp vendor/whisper.cpp
fi
cd vendor/whisper.cpp
make -j"$(sysctl -n hw.ncpu)" whisper-cli
echo "OK: $(pwd)/build/bin/whisper-cli"
echo "crea-app.sh lo impacchetta dentro Dictator.app/Contents/Resources/"
