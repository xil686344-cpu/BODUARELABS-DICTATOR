// Dictator — © 2026 BoduareLabs — Licenza MIT (vedi LICENSE)
import AppKit

// DictatorBar — variante da menu bar: l'icona vive accanto al Bluetooth,
// click = mostra/nasconde la pallina (GIF rossa/verde), niente icona nel Dock.
let app = NSApplication.shared
app.setActivationPolicy(.accessory)
let delegate = BarDelegate()
app.delegate = delegate
app.run()
