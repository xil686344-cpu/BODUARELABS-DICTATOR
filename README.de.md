🇬🇧 [English](README.md) · 🇮🇹 [Italiano](README.it.md) · 🇪🇸 [Español](README.es.md) · 🇫🇷 [Français](README.fr.md) · 🇩🇪 **Deutsch**

# DICTATOR

![Dictator: schwebende Kugel und Einstellungen](docs/screenshot-ball-de.png)

Eigenständige Mac-App, die Gesprochenes **mit Zeichensetzung anhört und transkribiert**,
direkt **in das ausgewählte Textfeld**. Eine **ziehbare Kugel** über
jeder App (Siri-Stil): Klicken zum Diktieren, Klicken zum Stoppen und Schreiben.

Signiert von BoduareLabs. Läuft ab **Catalina (10.15)**, Intel und Apple Silicon.
**Offline**: lokales whisper.cpp, keine Cloud, kein Konto.

## Sprachen

| | v0.1 | finale v1 |
|---|---|---|
| Italienisch | ✅ lädt und nutzt | eigenes Paket |
| Englisch | ✅ lädt und nutzt | eigenes Paket |
| Französisch, Spanisch, Deutsch | Demnächst | ✅ aus den Einstellungen ladbar |

Details in `docs/LINGUE.md` (derzeit auf Italienisch). Das animierte Logo (rundes Icon im Siri-Stil) gehört nach
`assets/Logo/logo.gif` — bis dahin erscheint die gezeichnete Kugel.

## Schnellstart (auf deinem Mac)

```bash
bash scripts/setup-whisper.sh        # baut whisper.cpp (Xcode oder CLT nötig)
bash scripts/download-model.sh base  # mehrsprachiges Modell, 142 MB (oder tiny/small)
bash Build/crea-app.sh               # -> Dictator.app (in Programme ziehen)
bash Build/crea-dmg.sh               # -> Dictator-0.1.0.dmg
```

Erster Start: Rechtsklick auf Dictator.app → Öffnen. Dann **Mikrofon** und
**Bedienungshilfen** erlauben (siehe `docs/PERMESSI.md`, derzeit auf Italienisch), Sprache in den Einstellungen laden
(Rechtsklick auf die Kugel) und in ein beliebiges Textfeld diktieren.

## Menüleisten-Variante: DictatorBar (grafischer Fork)

![DictatorBar animiert: Start, Zuhören, Transkription, Ziehen](docs/demo-bar-de.gif)

Lebt **in der Menüleiste** (Icon mit Cmd neben Bluetooth ziehen):
Klick = die Kugel erscheint mit der **Start**-Animation und bleibt dann bereit.
**Rot animiert = hört zu**, **grün animiert = transkribiert gerade**,
Rot statisch = bereit — **ein einziges Icon, das sich je nach Aktivität ändert**
(auch das im Menü wird beim Transkribieren grün). Die GIFs sind deine
(`assets/Logo/logo-apertura.gif` + `logo-ascolto.gif` + `logo-lavoro.gif`). Details in `docs/BAR.md`.

```bash
bash DictatorBar/Build/crea-app-bar.sh   # -> DictatorBar.app (läuft neben Dictator)
bash DictatorBar/Build/crea-dmg-bar.sh
```

## Struktur

```
Package.swift               SwiftPM (kein Xcode-Projekt zu pflegen)
Sources/Dictator/
  main.swift                Agent-Start (kein Dock)
  AppDelegate.swift          globaler Zustand + Menü
  FloatingBall.swift        Kugel: Ziehen, Klick, Puls, logo.gif
  AudioRecorder.swift       Mikrofon -> WAV -> afconvert 16 kHz
  WhisperEngine.swift        whisper-cli -> Text mit Zeichensetzung
  Typer.swift               Cmd+V ins gewählte Feld (Bedienungshilfen)
  Settings.swift            Sprachen, Download, Qualität, Berechtigungen
  ModelStore.swift           Sprachpakete + Modelle
Resources/Info.plist        LSUIElement, Mikrofon, 10.15+
scripts/ Build/             Setup, Download, .app, .dmg
docs/                       Architektur, Sprachen, Berechtigungen, Screenshots
assets/Logo/                logo.gif hier ablegen, sobald bereit
```

## Lizenz

**MIT © 2026 BoduareLabs** — vollständiger Text in [`LICENSE`](LICENSE).

Du darfst Kopien der Software nutzen, kopieren, ändern, zusammenführen, veröffentlichen, verteilen und verkaufen,
sofern du diesen Copyright-Hinweis und den Lizenztext beibehältst. Die Software wird „wie sie ist“ bereitgestellt, ohne Gewähr.










<p align="center">BoduareLabs ©</p>
