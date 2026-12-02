// Dictator — © 2026 BoduareLabs — Licenza MIT (vedi LICENSE)
import Foundation

/// Pacchi lingua: v0.1 usa un modello multilingue condiviso (whisper tiny/base/small);
/// i nomi per lingua restano come slot per i futuri modelli dedicati (v1 finale).
struct LangPack {
    let code: String      // it | en | fr | es | de
    let name: String
    let soon: Bool        // true = "Prossimamente" (disabilitato)
}

struct ModelStore {
    static let packs: [LangPack] = [
        LangPack(code: "it", name: "Italiano", soon: false),
        LangPack(code: "en", name: "Inglese", soon: false),
        LangPack(code: "fr", name: "Francese", soon: true),
        LangPack(code: "es", name: "Spagnolo", soon: true),
        LangPack(code: "de", name: "Tedesco", soon: true),
    ]
    static let qualities = ["tiny", "base", "small"]   // 75 / 142 / 466 MB

    static func pack(for code: String) -> LangPack? { packs.first { $0.code == code } }

    static var dir: URL {
        let d = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("Dictator/models")
        try? FileManager.default.createDirectory(at: d, withIntermediateDirectories: true)
        return d
    }

    /// File modello per la qualità scelta, o nil se da scaricare.
    static func modelURL(quality: String? = nil) -> URL? {
        let q = quality ?? DictatorState.shared.quality
        let u = dir.appendingPathComponent("ggml-\(q).bin")
        return FileManager.default.fileExists(atPath: u.path) ? u : nil
    }

    static func modelRemoteURL(quality: String) -> URL {
        URL(string: "https://huggingface.co/ggerganov/whisper.cpp/resolve/main/ggml-\(quality).bin")!
    }

    /// whisper-cli impacchettato nella app, o in PATH (setup-whisper.sh).
    static func whisperBinary() -> String? {
        if let b = Bundle.main.path(forResource: "whisper-cli", ofType: nil),
           FileManager.default.isExecutableFile(atPath: b) { return b }
        for p in ["/usr/local/bin/whisper-cli", "/opt/homebrew/bin/whisper-cli"] {
            if FileManager.default.isExecutableFile(atPath: p) { return p }
        }
        return nil
    }

    /// Scarica il modello con progresso. Ritorna task per eventuale annullo.
    @discardableResult
    static func download(quality: String,
                         progress: @escaping (Double) -> Void,
                         done: @escaping (Bool) -> Void) -> URLSessionDownloadTask {
        let dst = dir.appendingPathComponent("ggml-\(quality).bin")
        let task = URLSession.shared.downloadTask(with: modelRemoteURL(quality: quality)) { tmp, _, err in
            guard err == nil, let tmp = tmp else { done(false); return }
            try? FileManager.default.removeItem(at: dst)
            do { try FileManager.default.moveItem(at: tmp, to: dst); done(true) }
            catch { done(false) }
        }
        let obs = task.progress.observe(\.fractionCompleted) { p, _ in
            DispatchQueue.main.async { progress(p.fractionCompleted) }
        }
        // L'observer vive quanto il progress; il task lo trattiene fino a fine download.
        _ = obs
        task.resume()
        return task
    }
}
