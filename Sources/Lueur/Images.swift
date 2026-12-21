import AppKit

/// Images de l'app : icône de la barre de menus et symboles du calque.
enum Images {
    private static var symboles: [String: NSImage] = [:]

    static let barreDeMenus: NSImage = {
        if let image = modele(Bundle.main.url(forResource: "MenuBarIcon", withExtension: "png")) {
            image.size = NSSize(width: 18, height: 18)
            return image
        }
        return NSImage(systemSymbolName: "sparkle", accessibilityDescription: "Lueur") ?? NSImage()
    }()

    /// Cherche d'abord dans le dossier de l'utilisateur, puis dans l'app.
    static func symbole(_ nom: String) -> NSImage? {
        // Un simple nom de fichier, jamais un chemin.
        guard !nom.contains("/") else { return nil }
        if let image = symboles[nom] { return image }
        let dossiers = [FichierPhrases.dossierUtilisateur, Bundle.main.resourceURL].compactMap(\.self)
        for dossier in dossiers {
            if let image = modele(dossier.appending(path: "Symboles/\(nom).png")) {
                symboles[nom] = image
                return image
            }
        }
        return nil
    }

    static func oublierSymboles() { symboles = [:] }

    /// Image « modèle » : seule sa transparence compte, la couleur vient du contexte.
    private static func modele(_ url: URL?) -> NSImage? {
        guard let url, let image = NSImage(contentsOf: url) else { return nil }
        image.isTemplate = true
        return image
    }
}
