import Foundation

/// Une phrase affichée par le calque.
public struct Phrase: Codable, Hashable, Sendable {
    public var texte: String
    /// Lettres hébraïques facultatives, dessinées comme un glyphe.
    public var lettres: String?
    /// Nom facultatif d'un dessin PNG, sans extension.
    public var symbole: String?

    public init(texte: String, lettres: String? = nil, symbole: String? = nil) {
        self.texte = texte
        self.lettres = lettres
        self.symbole = symbole
    }

    /// Phrases de secours, si aucun fichier n'est disponible.
    public static let integrees = [
        Phrase(texte: "La lumière trouve son chemin jusqu'à moi."),
        Phrase(texte: "La chance m'accompagne aujourd'hui."),
        Phrase(texte: "L'abondance circule librement dans ma vie."),
    ]
}
