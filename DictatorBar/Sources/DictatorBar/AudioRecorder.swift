// Dictator — © 2026 BoduareLabs — Licenza MIT (vedi LICENSE)
import AVFoundation

/// Registra dal microfono in WAV nativo, poi converte a 16 kHz mono
/// con afconvert (di sistema) come vuole whisper.
final class AudioRecorder {
    static let shared = AudioRecorder()
    private let engine = AVAudioEngine()
    private var file: AVAudioFile?
    private var rawURL: URL?

    func start() throws {
        let dir = FileManager.default.temporaryDirectory
        rawURL = dir.appendingPathComponent("dictator-raw.wav")
        if let u = rawURL { try? FileManager.default.removeItem(at: u) }
        let input = engine.inputNode
        let fmt = input.outputFormat(forBus: 0)
        file = try AVAudioFile(forWriting: rawURL!, settings: fmt.settings)
        input.installTap(onBus: 0, bufferSize: 4096, format: fmt) { [weak self] buf, _ in
            try? self?.file?.write(from: buf)
        }
        engine.prepare()
        try engine.start()
    }

    /// Ferma e restituisce il WAV a 16 kHz mono, o nil.
    func stop() -> URL? {
        engine.stop()
        engine.inputNode.removeTap(onBus: 0)
        file = nil
        guard let src = rawURL else { return nil }
        let dst = FileManager.default.temporaryDirectory.appendingPathComponent("dictator-16k.wav")
        try? FileManager.default.removeItem(at: dst)
        let p = Process()
        p.launchPath = "/usr/bin/afconvert"
        p.arguments = ["-f", "WAVE", "-d", "LEI16@16000", "-c", "1", src.path, dst.path]
        p.launch(); p.waitUntilExit()
        guard p.terminationStatus == 0 else { return nil }
        return dst
    }
}
