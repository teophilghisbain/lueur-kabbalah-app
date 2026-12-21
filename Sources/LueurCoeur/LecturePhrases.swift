import Foundation

/// Problème de lecture du fichier, formulé pour être montré dans le menu.
public struct ErreurPhrases: Error, Equatable, Sendable {
    public let message: String

    public init(_ message: String) { self.message = message }
}

/// Lecture et écriture du contenu de `phrases.json`.
public enum LecturePhrases {
    private struct Document: Codable {
        var version: Int?
        var phrases: [Phrase]
    }

    public static func lire(_ donnees: Data) throws(ErreurPhrases) -> [Phrase] {
        let document: Document
        do {
            document = try JSONDecoder().decode(Document.self, from: donnees)
        } catch {
            throw ErreurPhrases(message(pour: error))
        }
        let phrases = document.phrases.compactMap(nettoyer)
        guard !phrases.isEmpty else { throw ErreurPhrases("Le fichier ne contient aucune phrase.") }
        return phrases
    }

    public static func ecrire(_ phrases: [Phrase]) throws -> Data {
        let encodeur = JSONEncoder()
        encodeur.outputFormatting = [.prettyPrinted, .withoutEscapingSlashes]
        return try encodeur.encode(Document(version: 1, phrases: phrases))
    }

    /// Retire les espaces superflus ; écarte une phrase sans texte.
    private static func nettoyer(_ phrase: Phrase) -> Phrase? {
        guard let texte = contenu(phrase.texte) else { return nil }
        return Phrase(texte: texte, lettres: contenu(phrase.lettres), symbole: contenu(phrase.symbole))
    }

    private static func contenu(_ chaine: String?) -> String? {
        let nette = chaine?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        return nette.isEmpty ? nil : nette
    }

    private static func message(pour erreur: any Error) -> String {
        switch erreur {
        case DecodingError.keyNotFound(let cle, let contexte):
            "\(emplacement(contexte))le champ « \(cle.stringValue) » manque."
        case DecodingError.typeMismatch(_, let contexte), DecodingError.valueNotFound(_, let contexte):
            "\(emplacement(contexte))le champ « \(contexte.codingPath.last?.stringValue ?? "?") » n'a pas le bon format."
        case DecodingError.dataCorrupted(let contexte):
            "JSON invalide\(ligne(contexte)). Vérifiez virgules et guillemets."
        default:
            "JSON invalide."
        }
    }

    private static func emplacement(_ contexte: DecodingError.Context) -> String {
        guard let rang = contexte.codingPath.lazy.compactMap(\.intValue).first else { return "Fichier : " }
        return "Phrase n° \(rang + 1) : "
    }

    /// Foundation indique la ligne fautive en anglais ; on n'en garde que le numéro.
    private static func ligne(_ contexte: DecodingError.Context) -> String {
        let detail = (contexte.underlyingError as NSError?)?.userInfo[NSDebugDescriptionErrorKey] as? String
        guard let numero = detail?.firstMatch(of: /line (\d+)/)?.1 else { return "" }
        return " près de la ligne \(numero)"
    }
}
