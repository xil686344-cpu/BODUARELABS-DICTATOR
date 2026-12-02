# DictatorBar — fork grafico da menu bar

Variante parallela di Dictator: l'app vive **nella barra dei menu, con l'icona
subito a sinistra del Bluetooth** (la trascini con Cmd dove vuoi), la pallina è un **popup**.

## Flusso

1. Avvii DictatorBar → icona rossa nel menu bar (+ pallina se "Mostra all'avvio").
2. Click sull'icona (o menu) → **appare la pallina** con l'animazione di **avvio**, poi resta pronta. Trascinabile.
3. Click nel campo di testo dove scrivere, poi click sulla pallina.
4. Pallina **rossa animata = in ascolto** → riclick per fermare.
5. Pallina **verde animata = sta trascrivendo** (whisper) → testo nel campo, anche l'icona nel menu diventa verde.
6. Pallina rossa ferma = pronta. Click destro = Impostazioni / Esci.

## Stati e GIF (tue, in `assets/Logo/`) — UNA sola icona che cambia

| Stato | File | Vista |
|---|---|---|
| avvio (2.5 s all'apertura) | `logo-apertura.gif`, animata | alone scuro che si accende |
| pronta | `logo-ascolto.gif`, ferma (`animates=false`) | rossa statica |
| in ascolto | `logo-ascolto.gif`, animata | rossa che ribolle |
| sta trascrivendo | `logo-lavoro.gif`, animata | verde che ribolle |

`NSImageView.animates` commuta fermo/anmato senza ricaricare nulla.
L'icona del menu bar è il primo frame della rossa (19px).

## Differenze dalla classica

- `BarDelegate.swift`: `NSStatusItem`, click sx = mostra/nascondi, dx = menu.
- `BallPopup.swift`: parte nascosta, stati idle/recording/working con le 2 GIF.
- `Settings.swift`: + checkbox "Mostra la pallina all'avvio".
- Motore identico (AudioRecorder, WhisperEngine, Typer, ModelStore copiati).
- Bundle `labs.boduare.dictatorbar`, eseguibile `DictatorBar` (convive con Dictator).

Build: `bash DictatorBar/Build/crea-app-bar.sh` poi `crea-dmg-bar.sh`.
whisper e modelli si riusano da `Dictator/` (`../vendor`, `../scripts`).
