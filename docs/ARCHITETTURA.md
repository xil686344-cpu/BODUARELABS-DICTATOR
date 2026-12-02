# Architettura Dictator v0.1

```
microfono → AudioRecorder (WAV) → afconvert (16 kHz mono) → whisper-cli → testo → Typer (Cmd+V)
```

- **FloatingBall** (`FloatingBall.swift`): `NSPanel` borderless 132px, livello floating,
  visibile su tutti gli Space. Trascinabile, click = registra/ferma, click destro = menu.
  Hit-test circolare: fuori dal cerchio i click passano attraverso.
- **AudioRecorder**: `AVAudioEngine` → WAV nativo → `/usr/bin/afconvert` a 16 kHz mono
  (niente DSP fatto in casa, niente dipendenze).
- **WhisperEngine**: lancia `whisper-cli -m modello -f wav -l lingua -otxt -nt`:
  **offline**, con **punteggiatura**, multilingue. Binario da `scripts/setup-whisper.sh`,
  impacchettato in `Contents/Resources/` da `Build/crea-app.sh`.
- **Typer**: incolla con Cmd+V via `CGEvent` e ripristina gli appunti dopo 0.5 s.
  Richiede Accessibilità (vedi `docs/PERMESSI.md`).
- **ModelStore**: modelli in `~/Library/Application Support/Dictator/models/`,
  download con progresso da Hugging Face in app o via `scripts/download-model.sh`.
- **App agent** (`LSUIElement` + `.accessory`): niente icona nel Dock, solo la pallina.
  Minimo: Catalina 10.15, Intel e Apple Silicon. Solo stdlib Apple + whisper.cpp.
