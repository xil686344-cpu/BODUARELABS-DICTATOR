// Dictator — © 2026 BoduareLabs — Licenza MIT (vedi LICENSE)
import AppKit

// Dictator — pallina flottante che trascrive la voce nel campo selezionato.
// Agent: niente icona nel Dock (vedi anche LSUIElement in Info.plist).
let app = NSApplication.shared
app.setActivationPolicy(.accessory)
let delegate = AppDelegate()
app.delegate = delegate
app.run()
