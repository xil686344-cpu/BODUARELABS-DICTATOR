🇬🇧 [English](README.md) · 🇮🇹 [Italiano](README.it.md) · 🇪🇸 **Español** · 🇫🇷 [Français](README.fr.md) · 🇩🇪 [Deutsch](README.de.md)

# DICTATOR

![Dictator: bola flotante y ajustes](docs/screenshot-ball-es.png)

App Mac **independiente** que **escucha y transcribe con puntuación** lo que dices,
directamente **en el campo de texto seleccionado**. Una **bola arrastrable** sobre
cada app (estilo Siri): clic para dictar, clic para detener y escribir.

BoduareLabs ©. Funciona en **Catalina (10.15)** y posteriores — **Monterey (12)** en Mac Pro 2013 (Trashcan) incluido, Intel y Apple Silicon.
**Sin conexión**: whisper.cpp en local, sin nube, sin cuenta.

## Idiomas

| | v0.1 | v1 final |
|---|---|---|
| Italiano | ✅ descarga y usa | paquete dedicado |
| Inglés | ✅ descarga y usa | paquete dedicado |
| Francés, Español, Alemán | Próximamente | ✅ descargables desde Ajustes |

Detalles en `docs/LINGUE.md` (actualmente en italiano). El logo animado (icono redondo estilo Siri) va en
`assets/Logo/logo.gif` — mientras tanto se ve la bola dibujada.

## Inicio rápido (en tu Mac)

```bash
bash scripts/setup-whisper.sh        # compila whisper.cpp (necesita Xcode o CLT)
bash scripts/download-model.sh base  # modelo multilingüe 142 MB (o tiny/small)
bash Build/crea-app.sh               # -> Dictator.app (arrastra a Aplicaciones)
bash Build/crea-dmg.sh               # -> Dictator-0.1.0.dmg
```

Primer arranque: clic derecho en Dictator.app → Abrir. Luego permite **Micrófono** y
**Accesibilidad** (ver `docs/PERMESSI.md`, actualmente en italiano), descarga el idioma desde Ajustes
(clic derecho en la bola) y dicta en cualquier campo de texto.

## Variante de barra de menús: DictatorBar (fork visual)

![DictatorBar animado: arranque, escucha, transcripción, arrastre](docs/demo-bar-es.gif)

Vive **en la barra de menús** (arrastra el icono con Cmd junto al Bluetooth):
clic = aparece la bola con la animación de **arranque**, luego queda lista.
**Roja animada = escuchando**, **verde animada = transcribiendo**,
roja fija = lista — **un solo icono que cambia según lo que hace**
(también el del menú se vuelve verde mientras transcribe). Los GIF son los tuyos
(`assets/Logo/logo-apertura.gif` + `logo-ascolto.gif` + `logo-lavoro.gif`). Detalles en `docs/BAR.md`.

```bash
bash DictatorBar/Build/crea-app-bar.sh   # -> DictatorBar.app (convive con Dictator)
bash DictatorBar/Build/crea-dmg-bar.sh
```

## Estructura

```
Package.swift               SwiftPM (sin proyecto Xcode que mantener)
Sources/Dictator/
  main.swift                arranque del agente (sin Dock)
  AppDelegate.swift          estado global + menú
  FloatingBall.swift        bola: arrastre, clic, pulso, logo.gif
  AudioRecorder.swift       micrófono -> WAV -> afconvert 16 kHz
  WhisperEngine.swift        whisper-cli -> texto con puntuación
  Typer.swift               Cmd+V en el campo seleccionado (Accesibilidad)
  Settings.swift            idiomas, descarga, calidad, permisos
  ModelStore.swift           paquetes de idioma + modelos
Resources/Info.plist        LSUIElement, micrófono, 10.15+
scripts/ Build/             instalación, descarga, .app, .dmg
docs/                       arquitectura, idiomas, permisos, capturas
assets/Logo/                pon aquí logo.gif cuando esté listo
```

## Monterey en Mac Pro 2013 (Trashcan): TIPS y SOLUCIONES

Pensado para este Mac: **Mac Pro 2013 (MacPro6,1, Trashcan) — Xeon de 6 núcleos, 64 GB de RAM, doble AMD FirePro D500 — con macOS Monterey (12.x)**, el último macOS oficial para esta máquina. Catalina sigue siendo compatible: abajo hay notas adicionales para Monterey.

- **Xcode en Monterey**: el último instalable es **14.2** (14.3 exige Ventura). Compila Intel nativo: los scripts de `Build/` y `scripts/` funcionan tal cual.
- **Primer inicio**: clic derecho en la app → Abrir; luego permite **Micrófono** y **Accesibilidad** en Ajustes del Sistema → Privacidad y Seguridad.
- **CPU, no GPU**: whisper y los motores locales corren en la CPU de 6 núcleos — modelos `tiny/base` casi en tiempo real, los grandes más lentos pero bien con 64 GB.
- **WORKAROUND whisper**: compila con `bash scripts/setup-whisper.sh` (basta CLT: `xcode-select --install`); si la descarga es lenta usa el modelo `base` (142 MB) en vez de `small`.

## Licencia

**MIT © 2026 BoduareLabs** — texto completo en [`LICENSE`](LICENSE).

Puedes usar, copiar, modificar, combinar, publicar, distribuir y vender
copias del software, siempre que mantengas este copyright y el texto
de la licencia. El software se proporciona "tal cual", sin garantías.










<p align="center">BoduareLabs ©</p>
