🇬🇧 [English](README.md) · 🇮🇹 **Italiano** · 🇪🇸 [Español](README.es.md) · 🇫🇷 [Français](README.fr.md) · 🇩🇪 [Deutsch](README.de.md)

# DICTATOR

![Dictator: pallina flottante e impostazioni](docs/screenshot-ball-it.png)

App Mac **stand-alone** che **ascolta e trascrive con punteggiatura** ciò che dici,
direttamente **nel campo di testo selezionato**. Una **pallina trascinabile** sopra
ogni app (stile Siri): click per dettare, click per fermare e scrivere.

BoduareLabs ©. Gira su **Catalina (10.15)** in poi — **Monterey (12)** su Mac Pro 2013 (Trashcan) incluso, Intel e Apple Silicon.
**Offline**: whisper.cpp in locale, niente cloud, niente account.

## Lingue

| | v0.1 | v1 finale |
|---|---|---|
| Italiano | ✅ scarica e usa | pacco dedicato |
| Inglese | ✅ scarica e usa | pacco dedicato |
| Francese, Spagnolo, Tedesco | Prossimamente | ✅ scaricabili dalle Impostazioni |

Dettagli in `docs/LINGUE.md`. Il logo animato (icona tonda stile Siri) va in
`assets/Logo/logo.gif` — finché manca si vede la pallina disegnata.

## Avvio rapido (sul Mac)

```bash
bash scripts/setup-whisper.sh        # compila whisper.cpp (serve Xcode o CLT)
bash scripts/download-model.sh base  # modello multilingue 142 MB (oppure tiny/small)
bash Build/crea-app.sh               # -> Dictator.app (trascina in Applicazioni)
bash Build/crea-dmg.sh               # -> Dictator-0.1.0.dmg
```

Primo avvio: click destro su Dictator.app → Apri. Poi consenti **Microfono** e
**Accessibilità** (vedi `docs/PERMESSI.md`), scarica la lingua dalle Impostazioni
(click destro sulla pallina) e detta in un campo di testo qualsiasi.

## Variante da menu bar: DictatorBar (fork grafico)

![DictatorBar animata: avvio, ascolto, trascrizione, trascinamento](docs/demo-bar-it.gif)

Vive **nella barra dei menu** (trascina l'icona con Cmd accanto al Bluetooth):
click = appare la pallina con l'animazione di **avvio**, poi resta pronta.
**Rossa animata = in ascolto**, **verde animata = sta trascrivendo**,
rossa ferma = pronta — **una sola icona che cambia in base a cosa fa**
(anche quella nel menu diventa verde mentre trascrive). Le GIF sono le tue
(`assets/Logo/logo-apertura.gif` + `logo-ascolto.gif` + `logo-lavoro.gif`). Dettagli in `docs/BAR.md`.

```bash
bash DictatorBar/Build/crea-app-bar.sh   # -> DictatorBar.app (convive con Dictator)
bash DictatorBar/Build/crea-dmg-bar.sh
```

## Struttura

```
Package.swift               SwiftPM (nessun progetto Xcode da mantenere)
Sources/Dictator/
  main.swift                avvio agent (niente Dock)
  AppDelegate.swift          stato globale + menu
  FloatingBall.swift        pallina: drag, click, pulse, logo.gif
  AudioRecorder.swift       microfono -> WAV -> afconvert 16 kHz
  WhisperEngine.swift        whisper-cli -> testo con punteggiatura
  Typer.swift               Cmd+V nel campo selezionato (Accessibilità)
  Settings.swift            lingue, download, qualità, permessi
  ModelStore.swift           pacchi lingua + modelli
Resources/Info.plist        LSUIElement, microfono, 10.15+
scripts/ Build/             setup, download, .app, .dmg
docs/                       architettura, lingue, permessi, screenshot
assets/Logo/                metti qui logo.gif quando è pronto
```

## Monterey su Mac Pro 2013 (Trashcan): TIPS e WORKAROUND

Pensato per questo Mac: **Mac Pro 2013 (MacPro6,1, Trashcan) — Xeon 6-core, 64 GB di RAM, doppia AMD FirePro D500 — con macOS Monterey (12.x)**, l'ultimo macOS ufficiale per questa macchina. Catalina resta supportata: sotto trovi note aggiuntive per Monterey.

- **Xcode su Monterey**: l'ultimo installabile è il **14.2** (dal 14.3 serve Ventura). Compila Intel nativo: gli script in `Build/` e `scripts/` funzionano così come sono.
- **Primo avvio**: tasto destro sull'app → Apri; poi consenti **Microfono** e **Accessibilità** in Impostazioni di Sistema → Privacy e Sicurezza.
- **CPU, non GPU**: whisper e i motori locali girano sul 6-core — i modelli `tiny/base` sono quasi in tempo reale, quelli grandi più lenti ma gestibili con 64 GB.
- **WORKAROUND whisper**: compila con `bash scripts/setup-whisper.sh` (basta CLT: `xcode-select --install`); se il download è lento prendi il modello `base` (142 MB) invece di `small`.

## Licenza

**MIT © 2026 BoduareLabs** — testo completo in [`LICENSE`](LICENSE).

Puoi usare, copiare, modificare, unire, pubblicare, distribuire e vendere
copie del software, a condizione di mantenere questo copyright e il testo
della licenza. Il software è fornito "così com'è", senza garanzie.










<p align="center">BoduareLabs ©</p>
