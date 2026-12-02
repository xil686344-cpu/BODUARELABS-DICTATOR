#!/bin/bash
# Scarica il modello whisper (default: base multilingue 142 MB) in ~/Library/Application Support/Dictator/models/
# Uso: bash scripts/download-model.sh [tiny|base|small]
set -e
Q="${1:-base}"
DST="$HOME/Library/Application Support/Dictator/models"
mkdir -p "$DST"
URL="https://huggingface.co/ggerganov/whisper.cpp/resolve/main/ggml-${Q}.bin"
echo "Scarico $URL ..."
curl -L --progress-bar -o "$DST/ggml-${Q}.bin" "$URL"
echo "OK: $DST/ggml-${Q}.bin"
