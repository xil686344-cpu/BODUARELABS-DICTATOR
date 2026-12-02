// Dictator — © 2026 BoduareLabs — Licenza MIT (vedi LICENSE)
import AppKit

/// UNA sola pallina che cambia animazione in base a cosa fa:
/// avvio -> rossa ferma (pronta) -> rossa animata (in ascolto) -> verde animata (sta trascrivendo).
final class BallPopup: NSPanel {
    enum St { case opening, idle, recording, working }

    private let root = BallRoot(frame: NSRect(x: 0, y: 0, width: 132, height: 132))
    private let gif = NSImageView(frame: NSRect(x: 6, y: 6, width: 120, height: 120))
    private var apertura: NSImage?
    private var red: NSImage?
    private var green: NSImage?
    private var openTimer: Timer?
    private(set) var st: St = .idle

    init() {
        super.init(contentRect: NSRect(x: 0, y: 0, width: 132, height: 132),
                   styleMask: [.borderless, .nonactivatingPanel, .fullSizeContentView],
                   backing: .buffered, defer: false)
        isOpaque = false
        backgroundColor = .clear
        hasShadow = false
        level = .floating
        collectionBehavior = [.canJoinAllSpaces, .stationary, .fullScreenAuxiliary]
        if let u = Bundle.main.url(forResource: "logo-apertura", withExtension: "gif") {
            apertura = NSImage(contentsOf: u)
        }
        if let u = Bundle.main.url(forResource: "logo-ascolto", withExtension: "gif") {
            red = NSImage(contentsOf: u)
        }
        if let u = Bundle.main.url(forResource: "logo-lavoro", withExtension: "gif") {
            green = NSImage(contentsOf: u)
        }
        gif.imageScaling = .scaleProportionallyUpOrDown
        gif.animates = false
        gif.image = red
        root.addSubview(gif)
        root.host = self
        contentView = root
        centerNearTopRight()
    }

    private func centerNearTopRight() {
        guard let scr = NSScreen.main?.visibleFrame else { return }
        setFrameOrigin(NSPoint(x: scr.maxX - 200, y: scr.maxY - 220))
    }

    override var canBecomeKey: Bool { true }

    /// Appare con l'animazione di avvio, poi resta pronta.
    func show() {
        orderFrontRegardless()
        setState(.opening)
        openTimer?.invalidate()
        openTimer = Timer.scheduledTimer(withTimeInterval: 2.5, repeats: false) { [weak self] _ in
            guard let s = self, s.st == .opening else { return }
            s.setState(.idle)
        }
    }

    func setState(_ s: St) {
        if s != .opening { openTimer?.invalidate() }
        st = s
        switch s {
        case .opening:   gif.image = apertura; gif.animates = true
        case .idle:      gif.image = red;       gif.animates = false
        case .recording: gif.image = red;       gif.animates = true
        case .working:   gif.image = green;     gif.animates = true
        }
        (NSApp.delegate as? BarDelegate)?.setMenuIcon(s)
    }

    func toggle() {
        if DictatorState.shared.isRecording { stopAndTranscribe() }
        else { startRecording() }
    }

    private func startRecording() {
        guard ModelStore.modelURL() != nil else {
            Flash.show("Scarica prima la lingua in Impostazioni (menu della barra)")
            (NSApp.delegate as? BarDelegate)?.openSettings()
            return
        }
        do {
            try AudioRecorder.shared.start()
            DictatorState.shared.isRecording = true
            setState(.recording)
        } catch {
            Flash.show("Microfono: consenti l'accesso nelle Preferenze di Sistema")
        }
    }

    private func stopAndTranscribe() {
        DictatorState.shared.isRecording = false
        setState(.working)
        guard let wav = AudioRecorder.shared.stop() else { setState(.idle); return }
        WhisperEngine.shared.transcribe(wav: wav) { [weak self] text in
            DispatchQueue.main.async {
                self?.setState(.idle)
                if text.isEmpty { Flash.show("Non ho capito, riprova") }
                else { Typer.insert(text) }
            }
        }
    }

    func showMenu() {
        let m = NSMenu()
        let s = NSMenuItem(title: "Impostazioni…", action: #selector(BarDelegate.openSettings), keyEquivalent: "")
        let q = NSMenuItem(title: "Esci", action: #selector(BarDelegate.quit), keyEquivalent: "")
        m.items = [s, q]
        NSMenu.popUpContextMenu(m, with: NSEvent(), for: root)
    }
}

/// Contenitore: drag, click = toggle, fuori dal cerchio i click passano.
final class BallRoot: NSView {
    weak var host: BallPopup?
    private var downAt = NSPoint.zero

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
    override func hitTest(_ p: NSPoint) -> NSView? {
        super.hitTest(p).map { _ in hypot(p.x - 66, p.y - 66) <= 52 ? self : nil } ?? nil
    }
}
