import AppKit
import LueurCoeur

/// Le fichier de phrases modifiable par l'utilisateur.
struct FichierPhrases {
    static let dossierUtilisateur = URL.applicationSupportDirectory.appending(path: "Lueur", directoryHint: .isDirectory)

    let dossier = Self.dossierUtilisateur
    private var url: URL { dossier.appending(path: "phrases.json") }
    private var origine: URL? { Bundle.main.url(forResource: "phrases", withExtension: "json") }
    private var existe: Bool { FileManager.default.fileExists(atPath: url.path(percentEncoded: false)) }

    /// Premier lancement : crée les dossiers et copie les phrases fournies.
    /// Un fichier déjà présent n'est jamais écrasé.
    func installer() {
        // Un échec ici se verra à la lecture, qui le signale dans le menu.
        try? FileManager.default.createDirectory(at: dossier.appending(path: "Symboles"), withIntermediateDirectories: true)
        if !existe, let origine { try? FileManager.default.copyItem(at: origine, to: url) }
    }

    func lire() throws(ErreurPhrases) -> [Phrase] {
        let donnees: Data
        do {
            donnees = try Data(contentsOf: url)
        } catch {
            throw ErreurPhrases("Le fichier de phrases est introuvable ou illisible.")
        }
        return try LecturePhrases.lire(donnees)
    }

    /// Ouvre le fichier dans l'éditeur par défaut, en le recréant s'il a disparu.
    func ouvrir() throws {
        installer()
        if !existe { try LecturePhrases.ecrire(Phrase.integrees).write(to: url, options: .withoutOverwriting) }
        if NSWorkspace.shared.open(url) { return }
        // Aucune app associée au JSON : TextEdit convient toujours.
        let textEdit = URL(filePath: "/System/Applications/TextEdit.app")
        NSWorkspace.shared.open([url], withApplicationAt: textEdit, configuration: NSWorkspace.OpenConfiguration())
    }
}
