import Foundation
import LueurCoeur
import Testing

/// Vérifie le fichier livré avec l'app, celui que modifient la plupart des contributions.
struct PhrasesFourniesTests {
    private static let ressources = URL(filePath: #filePath)
        .deletingLastPathComponent().deletingLastPathComponent().deletingLastPathComponent()
        .appending(path: "Resources")

    private func phrases() throws -> [Phrase] {
        try LecturePhrases.lire(Data(contentsOf: Self.ressources.appending(path: "phrases.json")))
    }

    @Test func `chaque phrase tient en 70 caractères`() throws {
        for phrase in try phrases() {
            #expect(phrase.texte.count <= 70, "Trop longue : \(phrase.texte)")
        }
    }

    @Test func `aucune phrase n'est en double`() throws {
        let textes = try phrases().map(\.texte)
        #expect(Set(textes).count == textes.count)
    }

    @Test func `chaque symbole cité existe`() throws {
        for nom in Set(try phrases().compactMap(\.symbole)) {
            let image = Self.ressources.appending(path: "Symboles/\(nom).png")
            #expect(FileManager.default.fileExists(atPath: image.path(percentEncoded: false)), "Symbole absent : \(nom)")
        }
    }
}
