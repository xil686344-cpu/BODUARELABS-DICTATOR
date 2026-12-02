// Dictator — © 2026 BoduareLabs — Licenza MIT (vedi LICENSE)
import AppKit
import AVFoundation

/// Pallina flottante 132px: trascinabile ovunque, click = registra/ferma,
/// click destro = menu (Impostazioni / Esci). Pulsazione rossa in registrazione.
final class FloatingBall: NSPanel {
    let ballView = BallView(frame: NSRect(x: 0, y: 0, width: 132, height: 132))

    init() {
        super.init(contentRect: NSRect(x: 200, y: 300, width: 132, height: 132),
                   styleMask: [.borderless, .nonactivatingPanel, .fullSizeContentView],
                   backing: .buffered, defer: false)
        isOpaque = false
        backgroundColor = .clear
        hasShadow = false
        level = .floating
        collectionBehavior = [.canJoinAllSpaces, .stationary, .fullScreenAuxiliary]
        contentView = ballView
        ballView.host = self
    }

    override var canBecomeKey: Bool { true }

    func toggle() {
        if DictatorState.shared.isRecording { stopAndTranscribe() }
        else { startRecording() }
    }

    private func startRecording() {
        guard ModelStore.modelURL() != nil else {
            BallView.flash("Scarica prima la lingua in Impostazioni (click destro)")
            (NSApp.delegate as? AppDelegate)?.openSettings()
            return
        }
        do {
            try AudioRecorder.shared.start()
            DictatorState.shared.isRecording = true
            ballView.setRecording(true)
        } catch {
            BallView.flash("Microfono: consenti l'accesso nelle Preferenze di Sistema")
        }
    }

    private func stopAndTranscribe() {
        DictatorState.shared.isRecording = false
        ballView.setRecording(false)
        guard let wav = AudioRecorder.shared.stop() else { return }
        BallView.flash("Trascrivo…")
        WhisperEngine.shared.transcribe(wav: wav) { text in
            DispatchQueue.main.async {
                if text.isEmpty { BallView.flash("Non ho capito, riprova") }
                else { Typer.insert(text) }
            }
        }
    }

    func showMenu() {
        let m = NSMenu()
        let s = NSMenuItem(title: "Impostazioni…", action: #selector(AppDelegate.openSettings), keyEquivalent: "")
        let q = NSMenuItem(title: "Esci", action: #selector(AppDelegate.quit), keyEquivalent: "")
        m.items = [s, q]
        NSMenu.popUpContextMenu(m, with: NSEvent(), for: ballView)
    }
}

/// Vista circolare: click dentro il cerchio = toggle, drag = sposta.
final class BallView: NSView {
    weak var host: FloatingBall?
    private var recording = false
    private var pulse: CAShapeLayer?
    private var downAt = NSPoint.zero

    override init(frame: NSRect) {
        super.init(frame: frame)
        wantsLayer = true
        layer?.backgroundColor = .clear
    }
    required init?(coder: NSCoder) { nil }

    /// Se in Resources c'è logo.gif lo usa al posto della pallina disegnata.
    private func logoImage() -> NSImage? {
        guard let url = Bundle.main.url(forResource: "logo", withExtension: "gif") else { return nil }
        return NSImage(contentsOf: url)
    }

    override func draw(_ r: NSRect) {
        if let logo = logoImage() {
            logo.draw(in: NSRect(x: 6, y: 6, width: 120, height: 120))
            return
        }
        let c = NSRect(x: 16, y: 16, width: 100, height: 100)
        let grad = NSGradient(colors: [NSColor(calibratedRed: 0.35, green: 0.55, blue: 1, alpha: 1),
                                       NSColor(calibratedRed: 0.55, green: 0.3, blue: 0.95, alpha: 1)])!
        let sh = NSShadow()
        sh.shadowColor = NSColor(calibratedRed: 0.4, green: 0.4, blue: 1, alpha: 0.7)
        sh.shadowBlurRadius = 22
        sh.set()
        grad.draw(in: NSBezierPath(ovalIn: c), angle: -45)
        NSShadow().set()
        // riflesso
        NSColor(white: 1, alpha: 0.35).setFill()
        NSBezierPath(ovalIn: NSRect(x: 36, y: 76, width: 60, height: 30)).fill()
        // microfono o punto rosso
        if recording {
            NSColor(calibratedRed: 1, green: 0.25, blue: 0.25, alpha: 1).setFill()
            NSBezierPath(ovalIn: NSRect(x: 56, y: 56, width: 20, height: 20)).fill()
        } else {
            NSColor.white.setFill()
            let mic = NSBezierPath(roundedRect: NSRect(x: 60, y: 52, width: 12, height: 26), xRadius: 6, yRadius: 6)
            mic.fill()
            let arc = NSBezierPath()
            arc.move(to: NSPoint(x: 52, y: 66)); arc.appendArc(withCenter: NSPoint(x: 66, y: 66), radius: 14, startAngle: 180, endAngle: 360)
            arc.lineWidth = 4; arc.stroke()
            NSBezierPath(rect: NSRect(x: 64, y: 44, width: 4, height: 12)).fill()
        }
    }

    func setRecording(_ on: Bool) {
        recording = on
        needsDisplay = true
        pulse?.removeFromSuperlayer(); pulse = nil
        guard on, let layer = layer else { return }
        let ring = CAShapeLayer()
        ring.frame = NSRect(x: 16, y: 16, width: 100, height: 100)
        ring.path = CGPath(ellipseIn: ring.bounds, transform: nil)
        ring.fillColor = .clear
        ring.strokeColor = NSColor(calibratedRed: 1, green: 0.4, blue: 0.4, alpha: 0.9).cgColor
        ring.lineWidth = 3
        let anim = CABasicAnimation(keyPath: "transform.scale")
        anim.fromValue = 1; anim.toValue = 1.35
        anim.duration = 0.9; anim.autoreverses = true; anim.repeatCount = .infinity
        ring.add(anim, forKey: "pulse")
        layer.addSublayer(ring)
        pulse = ring
    }

    override func mouseDown(with e: NSEvent) { downAt = e.locationInWindow }
    override func mouseDragged(with e: NSEvent) {
        guard let w = window else { return }
        var f = w.frame
        f.origin.x += e.locationInWindow.x - downAt.x
        f.origin.y += e.locationInWindow.y - downAt.y
        w.setFrameOrigin(f.origin)
    }
    override func mouseUp(with e: NSEvent) {
        if hypot(e.locationInWindow.x - downAt.x, e.locationInWindow.y - downAt.y) < 5 { host?.toggle() }
    }
    override func rightMouseDown(with e: NSEvent) { host?.showMenu() }

    /// Click dentro il cerchio, fuori = passa attraverso.
    override func hitTest(_ p: NSPoint) -> NSView? {
        super.hitTest(p).map { _ in hypot(p.x - 66, p.y - 66) <= 52 ? self : nil } ?? nil
    }

    static func flash(_ msg: String) {
        let a = NSAlert()
        a.messageText = "Dictator"
        a.informativeText = msg
        a.addButton(withTitle: "OK")
        a.runModal()
    }
}
