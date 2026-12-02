// Dictator — © 2026 BoduareLabs — Licenza MIT (vedi LICENSE)
import AppKit

/// Avviso semplice in stile Dictator.
enum Flash {
    static func show(_ msg: String) {
        let a = NSAlert()
        a.messageText = "Dictator"
        a.informativeText = msg
        a.addButton(withTitle: "OK")
        a.runModal()
    }
}

/// L'icona nel menu bar (trascinala con Cmd accanto al Bluetooth),
/// il menu e la proprietà della pallina popup.
final class BarDelegate: NSObject, NSApplicationDelegate {
    var item: NSStatusItem!
    var popup: BallPopup!
    var settings: SettingsWindow!
    var iconRed: NSImage?
    var iconGreen: NSImage?

    func applicationDidFinishLaunching(_ note: Notification) {
        popup = BallPopup()
        settings = SettingsWindow()
        item = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)
        if let u = Bundle.main.url(forResource: "logo-ascolto", withExtension: "gif") {
            iconRed = NSImage(contentsOf: u)
        }
        if let u = Bundle.main.url(forResource: "logo-lavoro", withExtension: "gif") {
            iconGreen = NSImage(contentsOf: u)
        }
        if let b = item.button {
            iconRed?.size = NSSize(width: 19, height: 19)
            b.image = iconRed
            if b.image == nil { b.title = "●" }
            b.target = self
            b.action = #selector(toggleBall)
        }
        let m = NSMenu()
        m.items = [
            NSMenuItem(title: "Mostra/nascondi pallina", action: #selector(toggleBall), keyEquivalent: ""),
            NSMenuItem(title: "Impostazioni…", action: #selector(openSettings), keyEquivalent: ""),
            NSMenuItem.separator(),
            NSMenuItem(title: "Esci", action: #selector(quit), keyEquivalent: ""),
        ]
        item.menu = nil // click sinistro = toggle, click destro = menu via mouseDown
        item.button?.sendAction(on: [.leftMouseUp, .rightMouseUp])
        _ = m
        if DictatorState.shared.showBallAtLaunch { popup.show() }
    }

    /// L'icona nel menu rispecchia la pallina: verde mentre trascrive, rossa nel resto.
    func setMenuIcon(_ s: BallPopup.St) {
        guard let b = item.button else { return }
        let img = (s == .working) ? iconGreen : iconRed
        img?.size = NSSize(width: 19, height: 19)
        b.image = img
    }

    @objc func toggleBall() {
        guard let ev = NSApp.currentEvent, ev.type == .rightMouseUp else {
            if popup.isVisible { popup.orderOut(nil) } else { popup.show() }
            return
        }
        let m = NSMenu()
        m.items = [
            NSMenuItem(title: "Impostazioni…", action: #selector(openSettings), keyEquivalent: ""),
            NSMenuItem(title: "Esci", action: #selector(quit), keyEquivalent: ""),
        ]
        for i in m.items { i.target = self }
        item.popUpMenu(m)
    }

    @objc func openSettings() { settings.show() }
    @objc func quit() { NSApp.terminate(nil) }
}
