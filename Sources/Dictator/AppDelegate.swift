// Dictator — © 2026 BoduareLabs — Licenza MIT (vedi LICENSE)
import AppKit

/// Stato globale condiviso tra pallina, registratore e impostazioni.
final class DictatorState {
    static let shared = DictatorState()
    var language = "it"          // it | en (fr/es/de in arrivo)
    var quality = "base"        // tiny | base | small
    var isRecording = false
    private init() {
        let d = UserDefaults.standard
        if let l = d.string(forKey: "lang"), ModelStore.pack(for: l)?.soon == false { language = l }
        if let q = d.string(forKey: "quality") { quality = q }
    }
    func save() {
        UserDefaults.standard.set(language, forKey: "lang")
        UserDefaults.standard.set(quality, forKey: "quality")
    }
}

final class AppDelegate: NSObject, NSApplicationDelegate {
    var ball: FloatingBall!
    var settings: SettingsWindow!

    func applicationDidFinishLaunching(_ note: Notification) {
        ball = FloatingBall()
        ball.orderFrontRegardless()
        settings = SettingsWindow()
    }

    @objc func openSettings() { settings.show() }
    @objc func quit() { NSApp.terminate(nil) }
}
