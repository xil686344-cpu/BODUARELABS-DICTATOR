// Dictator — © 2026 BoduareLabs — Licenza MIT (vedi LICENSE)
import AppKit

/// Finestra impostazioni: lingue con download, qualità modello, permessi.
final class SettingsWindow {
    private let win = NSWindow(contentRect: NSRect(x: 0, y: 0, width: 460, height: 380),
                               styleMask: [.titled, .closable], backing: .buffered, defer: false)
    private let stack = NSStackView()
    private var progressBar: NSProgressIndicator?
    private var progressLabel: NSTextField?

    init() {
        win.title = "Dictator Bar — Impostazioni"
        win.center()
        stack.orientation = .vertical
        stack.alignment = .leading
        stack.spacing = 8
        stack.edgeInsets = NSEdgeInsets(top: 14, left: 14, bottom: 14, right: 14)
        win.contentView = stack
        rebuild()
    }

    func show() { rebuild(); win.makeKeyAndOrderFront(nil); NSApp.activate(ignoringOtherApps: true) }

    private func title(_ s: String) -> NSTextField {
        let t = NSTextField(labelWithString: s)
        t.font = NSFont.boldSystemFont(ofSize: 13)
        return t
    }

    private func rebuild() {
        stack.arrangedSubviews.forEach { $0.removeFromSuperview() }
        let st = DictatorState.shared

        stack.addArrangedSubview(title("Lingua di dettatura"))
        for p in ModelStore.packs {
            let row = NSStackView()
            row.orientation = .horizontal; row.spacing = 8
            let dot = NSTextField(labelWithString: st.language == p.code ? "●" : "○")
            dot.textColor = st.language == p.code ? .systemGreen : .secondaryLabelColor
            let name = NSTextField(labelWithString: p.name)
            name.frame.size.width = 90
            row.addArrangedSubview(dot); row.addArrangedSubview(name)
            if p.soon {
                let tag = NSTextField(labelWithString: "Prossimamente (v1 finale)")
                tag.textColor = .secondaryLabelColor
                row.addArrangedSubview(tag)
            } else {
                let installed = ModelStore.modelURL() != nil
                let use = NSButton(title: "Usa", target: self, action: #selector(useLang(_:)))
                use.tag = p.code.hashValue
                use.isEnabled = installed && st.language != p.code
                row.addArrangedSubview(use)
                let dl = NSButton(title: installed ? "Scaricata ✓" : "Scarica", target: self, action: #selector(download(_:)))
                dl.isEnabled = !installed
                row.addArrangedSubview(dl)
            }
            stack.addArrangedSubview(row)
        }

        stack.addArrangedSubview(title("Qualità modello (download unico, multilingue)"))
        let qrow = NSStackView(); qrow.orientation = .horizontal; qrow.spacing = 8
        let pop = NSPopUpButton()
        pop.addItems(withTitles: ["tiny · 75 MB · veloce", "base · 142 MB · consigliato", "small · 466 MB · precisa"])
        pop.selectItem(at: ["tiny", "base", "small"].firstIndex(of: st.quality) ?? 1)
        pop.target = self; pop.action = #selector(pickQuality(_:))
        qrow.addArrangedSubview(pop)
        stack.addArrangedSubview(qrow)

        progressLabel = NSTextField(labelWithString: "")
        progressBar = NSProgressIndicator()
        progressBar!.isIndeterminate = false; progressBar!.minValue = 0; progressBar!.maxValue = 1
        progressBar!.frame.size = NSSize(width: 400, height: 16)
        stack.addArrangedSubview(progressLabel!); stack.addArrangedSubview(progressBar!)

        stack.addArrangedSubview(title("Avvio"))
        let brow = NSStackView(); brow.orientation = .horizontal; brow.spacing = 8
        let show = NSButton(checkboxWithTitle: "Mostra la pallina all'avvio", target: self, action: #selector(toggleBallAtLaunch(_:)))
        show.state = DictatorState.shared.showBallAtLaunch ? .on : .off
        brow.addArrangedSubview(show)
        stack.addArrangedSubview(brow)
        stack.addArrangedSubview(title("Permessi (richiesti da macOS)"))        let prow = NSStackView(); prow.orientation = .horizontal; prow.spacing = 8
        let mic = NSButton(title: "Microfono…", target: self, action: #selector(openMic(_:)))
        let ax = NSButton(title: "Accessibilità…", target: self, action: #selector(openAX(_:)))
        prow.addArrangedSubview(mic); prow.addArrangedSubview(ax)
        stack.addArrangedSubview(prow)
        let note = NSTextField(labelWithString: "v0.1: italiano + inglese. Francese, spagnolo e tedesco arrivano con la v1 finale.")
        note.textColor = .secondaryLabelColor
        stack.addArrangedSubview(note)
        win.layoutIfNeeded()
    }

    @objc private func useLang(_ b: NSButton) {
        for p in ModelStore.packs where p.code.hashValue == b.tag { DictatorState.shared.language = p.code }
        DictatorState.shared.save(); rebuild()
    }

    @objc private func download(_ b: NSButton) {
        b.isEnabled = false
        progressLabel?.stringValue = "Download modello…"
        ModelStore.download(quality: DictatorState.shared.quality, progress: { [weak self] f in
            self?.progressBar?.doubleValue = f
            self?.progressLabel?.stringValue = String(format: "Download… %d%%", Int(f * 100))
        }, done: { [weak self] ok in
            self?.progressLabel?.stringValue = ok ? "Modello pronto ✓" : "Download fallito, riprova"
            self?.rebuild()
        })
    }

    @objc private func pickQuality(_ pop: NSPopUpButton) {
        DictatorState.shared.quality = ModelStore.qualities[pop.indexOfSelectedItem]
        DictatorState.shared.save(); rebuild()
    }

    @objc private func toggleBallAtLaunch(_ b: NSButton) {
        DictatorState.shared.showBallAtLaunch = (b.state == .on)
        DictatorState.shared.save()
    }

    @objc private func openMic(_ b: NSButton) {
        NSWorkspace.shared.open(URL(string: "x-apple.systempreferences:com.apple.preference.security?Privacy_Microphone")!)
    }
    @objc private func openAX(_ b: NSButton) {
        NSWorkspace.shared.open(URL(string: "x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility")!)
    }
}
