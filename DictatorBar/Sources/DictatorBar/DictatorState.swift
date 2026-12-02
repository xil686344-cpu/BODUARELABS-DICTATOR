// Dictator — © 2026 BoduareLabs — Licenza MIT (vedi LICENSE)
import Foundation

/// Stato condiviso della variante Bar.
final class DictatorState {
    static let shared = DictatorState()
    var language = "it"
    var quality = "base"
    var isRecording = false
    var showBallAtLaunch = true
    private init() {
        let d = UserDefaults.standard
        if let l = d.string(forKey: "bar.lang"), ModelStore.pack(for: l)?.soon == false { language = l }
        if let q = d.string(forKey: "bar.quality") { quality = q }
        if d.object(forKey: "bar.showBall") != nil { showBallAtLaunch = d.bool(forKey: "bar.showBall") }
    }
    func save() {
        UserDefaults.standard.set(language, forKey: "bar.lang")
        UserDefaults.standard.set(quality, forKey: "bar.quality")
        UserDefaults.standard.set(showBallAtLaunch, forKey: "bar.showBall")
    }
}
