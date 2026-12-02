// Dictator — © 2026 BoduareLabs — Licenza MIT (vedi LICENSE)
import Foundation

/// Lancia whisper-cli sul WAV e restituisce il testo con punteggiatura.
final class WhisperEngine {
    static let shared = WhisperEngine()

    func transcribe(wav: URL, done: @escaping (String) -> Void) {
        guard let bin = ModelStore.whisperBinary() else {
            DispatchQueue.main.async { BallView.flash("whisper-cli non trovato: lancia scripts/setup-whisper.sh e ricrea la app") }
            done(""); return
        }
        guard let model = ModelStore.modelURL() else { done(""); return }
        let st = DictatorState.shared
        let outBase = FileManager.default.temporaryDirectory.appendingPathComponent("dictator-out").path
        let p = Process()
        p.launchPath = bin
        p.arguments = ["-m", model.path, "-f", wav.path, "-l", st.language,
                       "-otxt", "-of", outBase, "-nt", "-t", "4"]
        p.qualityOfService = .userInitiated
        DispatchQueue.global(qos: .userInitiated).async {
            p.launch(); p.waitUntilExit()
            var text = (try? String(contentsOfFile: outBase + ".txt", encoding: .utf8)) ?? ""
            text = text.trimmingCharacters(in: .whitespacesAndNewlines)
            done(text)
        }
    }
}
