// Dictator — © 2026 BoduareLabs — Licenza MIT (vedi LICENSE)
import AppKit
import ApplicationServices

/// Scrive nel campo di testo selezionato: incolla con Cmd+V
/// (ripristina gli appunti dopo), fallback digitazione tasto per tasto.
enum Typer {
    static func insert(_ text: String) {
        guard trusted() else { return }
        let pb = NSPasteboard.general
        let saved = pb.string(forType: .string)
        pb.clearContents()
        pb.setString(text + " ", forType: .string)
        keyCombo(keyCode: 9, flags: .maskCommand)   // Cmd+V
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            pb.clearContents()
            if let s = saved { pb.setString(s, forType: .string) }
        }
    }

    private static func keyCombo(keyCode: CGKeyCode, flags: CGEventFlags) {
        guard let src = CGEventSource(stateID: .hidSystemState) else { return }
        let down = CGEvent(keyboardEventSource: src, virtualKey: keyCode, keyDown: true)
        let up = CGEvent(keyboardEventSource: src, virtualKey: keyCode, keyDown: false)
        down?.flags = flags; up?.flags = flags
        down?.post(tap: .cghidEventTap); up?.post(tap: .cghidEventTap)
    }

    @discardableResult
    private static func trusted() -> Bool {
        let opts = [kAXTrustedCheckOptionPrompt.takeUnretainedValue() as String: true] as CFDictionary
        let ok = AXIsProcessTrustedWithOptions(opts)
        if !ok {
            BallView.flash("Consenti Dictator in Preferenze di Sistema → Sicurezza e Privacy → Accessibilità, poi riprova.")
        }
        return ok
    }
}
