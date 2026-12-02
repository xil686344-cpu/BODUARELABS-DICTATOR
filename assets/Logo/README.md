# Logo animato

Metti qui il file del logo quando è pronto:

```
assets/Logo/logo.gif
```

La pallina lo usa automaticamente al posto della pallina disegnata
(vedi `BallView.logoImage()`): GIF animata 120×120 consigliata,
sfondo trasparente, stile icona tonda tipo Siri.

Lo script `Build/crea-app.sh` lo copia in `Dictator.app/Contents/Resources/`
se presente. In v0.1 senza logo si vede la pallina blu/viola disegnata.
