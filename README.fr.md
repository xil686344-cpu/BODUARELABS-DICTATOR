🇬🇧 [English](README.md) · 🇮🇹 [Italiano](README.it.md) · 🇪🇸 [Español](README.es.md) · 🇫🇷 **Français** · 🇩🇪 [Deutsch](README.de.md)

# DICTATOR

![Dictator : boule flottante et réglages](docs/screenshot-ball-fr.png)

App Mac **autonome** qui **écoute et transcrit avec ponctuation** ce que vous dites,
directement **dans le champ de texte sélectionné**. Une **boule déplaçable** au-dessus
de chaque app (style Siri) : clic pour dicter, clic pour arrêter et écrire.

BoduareLabs ©. Fonctionne sur **Catalina (10.15)** et versions suivantes — **Monterey (12)** sur Mac Pro 2013 (Trashcan) inclus, Intel et Apple Silicon.
**Hors ligne** : whisper.cpp en local, pas de cloud, pas de compte.

## Langues

| | v0.1 | v1 finale |
|---|---|---|
| Italien | ✅ télécharge et utilise | pack dédié |
| Anglais | ✅ télécharge et utilise | pack dédié |
| Français, Espagnol, Allemand | Bientôt | ✅ téléchargeables depuis Réglages |

Détails dans `docs/LINGUE.md` (actuellement en italien). Le logo animé (icône ronde style Siri) va dans
`assets/Logo/logo.gif` — en attendant, c'est la boule dessinée qui s'affiche.

## Démarrage rapide (sur votre Mac)

```bash
bash scripts/setup-whisper.sh        # compile whisper.cpp (Xcode ou CLT requis)
bash scripts/download-model.sh base  # modèle multilingue 142 MB (ou tiny/small)
bash Build/crea-app.sh               # -> Dictator.app (glisser vers Applications)
bash Build/crea-dmg.sh               # -> Dictator-0.1.0.dmg
```

Premier lancement : clic droit sur Dictator.app → Ouvrir. Puis autorisez **Microphone** et
**Accessibilité** (voir `docs/PERMESSI.md`, actuellement en italien), téléchargez la langue depuis Réglages
(clic droit sur la boule) et dictez dans n'importe quel champ de texte.

## Variante barre des menus : DictatorBar (fork visuel)

![DictatorBar animé : démarrage, écoute, transcription, déplacement](docs/demo-bar-fr.gif)

Elle vit **dans la barre des menus** (glissez l'icône avec Cmd à côté du Bluetooth) :
clic = la boule apparaît avec l'animation de **démarrage**, puis reste prête.
**Rouge animé = écoute**, **vert animé = transcription en cours**,
rouge fixe = prête — **une seule icône qui change selon ce qu'elle fait**
(celle du menu devient verte pendant la transcription aussi). Les GIF sont les vôtres
(`assets/Logo/logo-apertura.gif` + `logo-ascolto.gif` + `logo-lavoro.gif`). Détails dans `docs/BAR.md`.

```bash
bash DictatorBar/Build/crea-app-bar.sh   # -> DictatorBar.app (cohabite avec Dictator)
bash DictatorBar/Build/crea-dmg-bar.sh
```

## Structure

```
Package.swift               SwiftPM (aucun projet Xcode à maintenir)
Sources/Dictator/
  main.swift                lancement de l'agent (sans Dock)
  AppDelegate.swift          état global + menu
  FloatingBall.swift        boule : déplacement, clic, pulsation, logo.gif
  AudioRecorder.swift       microphone -> WAV -> afconvert 16 kHz
  WhisperEngine.swift        whisper-cli -> texte ponctué
  Typer.swift               Cmd+V dans le champ sélectionné (Accessibilité)
  Settings.swift            langues, téléchargement, qualité, permissions
  ModelStore.swift           packs de langue + modèles
Resources/Info.plist        LSUIElement, microphone, 10.15+
scripts/ Build/             installation, téléchargement, .app, .dmg
docs/                       architecture, langues, permissions, captures
assets/Logo/                mettez logo.gif ici quand il est prêt
```

## Monterey sur Mac Pro 2013 (Trashcan) : TIPS et SOLUTIONS

Pensé pour ce Mac : **Mac Pro 2013 (MacPro6,1, Trashcan) — Xeon 6 cœurs, 64 Go de RAM, double AMD FirePro D500 — sous macOS Monterey (12.x)**, le dernier macOS officiel pour cette machine. Catalina reste pris en charge : ci-dessous des notes pour Monterey.

- **Xcode sur Monterey** : le plus récent installable est **14.2** (14.3 exige Ventura). Compile en Intel natif : les scripts de `Build/` et `scripts/` marchent tels quels.
- **Premier lancement** : clic droit sur l'app → Ouvrir ; puis autorise **Micro** et **Accessibilité** dans Réglages Système → Confidentialité et Sécurité.
- **CPU, pas GPU** : whisper et les moteurs locaux tournent sur le CPU 6 cœurs — modèles `tiny/base` quasi temps réel, les gros plus lents mais OK avec 64 Go.
- **WORKAROUND whisper** : compile avec `bash scripts/setup-whisper.sh` (CLT suffit : `xcode-select --install`) ; si le téléchargement est lent, prends le modèle `base` (142 Mo) au lieu de `small`.

## Licence

**MIT © 2026 BoduareLabs** — texte complet dans [`LICENSE`](LICENSE).

Vous pouvez utiliser, copier, modifier, fusionner, publier, distribuer et vendre
des copies du logiciel, à condition de conserver ce copyright et le texte
de la licence. Le logiciel est fourni « tel quel », sans garantie.










<p align="center">BoduareLabs ©</p>
