🇬🇧 **English** · 🇮🇹 [Italiano](README.it.md) · 🇪🇸 [Español](README.es.md) · 🇫🇷 [Français](README.fr.md) · 🇩🇪 [Deutsch](README.de.md)

# DICTATOR

![Dictator: floating ball and settings](docs/screenshot-ball-en.png)

Stand-alone Mac app that **listens and transcribes with punctuation** what you say,
directly **into the selected text field**. A **draggable ball** floating over
every app (Siri-style): click to dictate, click again to stop and type.

BoduareLabs ©. Runs on **Catalina (10.15)** and later — including **Monterey (12)** on Mac Pro 2013 (Trashcan), Intel and Apple Silicon.
**Offline**: local whisper.cpp, no cloud, no account.

## Languages

| | v0.1 | final v1 |
|---|---|---|
| Italian | ✅ downloads and works | dedicated pack |
| English | ✅ downloads and works | dedicated pack |
| French, Spanish, German | Coming soon | ✅ downloadable from Settings |

Details in `docs/LINGUE.md` (currently in Italian). The animated logo (round Siri-style icon) goes in
`assets/Logo/logo.gif` — until then you see the drawn ball.

## Quick start (on your Mac)

```bash
bash scripts/setup-whisper.sh        # builds whisper.cpp (needs Xcode or CLT)
bash scripts/download-model.sh base  # multilingual model 142 MB (or tiny/small)
bash Build/crea-app.sh               # -> Dictator.app (drag into Applications)
bash Build/crea-dmg.sh               # -> Dictator-0.1.0.dmg
```

First launch: right-click Dictator.app → Open. Then allow **Microphone** and
**Accessibility** (see `docs/PERMESSI.md`, currently in Italian), download the language from Settings
(right-click the ball) and dictate into any text field.

## Menu-bar variant: DictatorBar (visual fork)

![Animated DictatorBar: launch, listening, transcription, dragging](docs/demo-bar-en.gif)

It lives **in the menu bar** (drag the icon with Cmd next to Bluetooth):
click = the ball appears with the **launch** animation, then stays ready.
**Animated red = listening**, **animated green = transcribing**,
still red = ready — **a single icon that changes with what it is doing**
(the menu one turns green while transcribing too). The GIFs are yours
(`assets/Logo/logo-apertura.gif` + `logo-ascolto.gif` + `logo-lavoro.gif`). Details in `docs/BAR.md`.

```bash
bash DictatorBar/Build/crea-app-bar.sh   # -> DictatorBar.app (runs alongside Dictator)
bash DictatorBar/Build/crea-dmg-bar.sh
```

## Structure

```
Package.swift               SwiftPM (no Xcode project to maintain)
Sources/Dictator/
  main.swift                agent launch (no Dock)
  AppDelegate.swift          global state + menu
  FloatingBall.swift        ball: drag, click, pulse, logo.gif
  AudioRecorder.swift       microphone -> WAV -> afconvert 16 kHz
  WhisperEngine.swift        whisper-cli -> punctuated text
  Typer.swift               Cmd+V into the selected field (Accessibility)
  Settings.swift            languages, download, quality, permissions
  ModelStore.swift           language packs + models
Resources/Info.plist        LSUIElement, microphone, 10.15+
scripts/ Build/             setup, download, .app, .dmg
docs/                       architecture, languages, permissions, screenshots
assets/Logo/                put logo.gif here when ready
```

## Monterey on Mac Pro 2013 (Trashcan): TIPS and WORKAROUNDS

Written for this Mac: **Mac Pro 2013 (MacPro6,1, Trashcan) — 6-core Xeon, 64 GB RAM, dual AMD FirePro D500 — running macOS Monterey (12.x)**, the last official macOS for this machine. Catalina is still supported: below are extra notes for Monterey.

- **Xcode on Monterey**: the newest installable Xcode is **14.2** (14.3 needs Ventura). Builds Intel-native: scripts in `Build/` and `scripts/` work as-is.
- **First launch**: right-click the app → Open; then allow **Microphone** and **Accessibility** in System Settings → Privacy & Security.
- **CPU, not GPU**: whisper and local engines run on the 6-core CPU — `tiny/base` models are near real-time, bigger ones slower but fine with 64 GB.
- **WORKAROUND whisper**: build with `bash scripts/setup-whisper.sh` (CLT only: `xcode-select --install`); if downloads are slow grab the `base` model (142 MB) instead of `small`.

## License

**MIT © 2026 BoduareLabs** — full text in [`LICENSE`](LICENSE).

You may use, copy, modify, merge, publish, distribute and sell
copies of the software, provided you keep this copyright notice and the license
text. The software is provided "as is", without warranty.










<p align="center">BoduareLabs ©</p>
