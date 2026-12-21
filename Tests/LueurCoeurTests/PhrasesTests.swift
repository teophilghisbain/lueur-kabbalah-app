import Foundation
import LueurCoeur
import Testing

struct PhrasesTests {
    private func lire(_ json: String) throws -> [Phrase] {
        try LecturePhrases.lire(Data(json.utf8))
    }

    private func message(_ json: String) throws -> String {
        try #require(throws: ErreurPhrases.self) { try lire(json) }.message
    }

    @Test func `lit une phrase complète et une phrase minimale`() throws {
        let phrases = try lire("""
            {"version":1,"phrases":[
              {"texte":"Un\\nDeux","lettres":"סאל","symbole":"arbre-de-vie"},
              {"texte":"  Seule  ","lettres":""}]}
            """)
        #expect(phrases == [
            Phrase(texte: "Un\nDeux", lettres: "סאל", symbole: "arbre-de-vie"),
            Phrase(texte: "Seule"),
        ])
    }

    @Test func `la syntaxe fautive est signalée avec sa ligne`() throws {
        let texte = try message("{\"phrases\":[\n{\"texte\":\"a\"}\n{\"texte\":\"b\"}]}")
        #expect(texte.hasPrefix("JSON invalide près de la ligne 3"))
    }

    @Test func `le champ manquant est localisé`() throws {
        #expect(try message(#"{"phrases":[{"texte":"a"},{"lettres":"א"}]}"#)
            == "Phrase n° 2 : le champ « texte » manque.")
    }

    @Test(arguments: ["", "[]", #"{"phrases":[]}"#, #"{"phrases":[{"texte":" "}]}"#, #"{"phrases":[{"texte":3}]}"#])
    func `les contenus inutilisables sont refusés`(json: String) {
        #expect(throws: ErreurPhrases.self) { try lire(json) }
    }

    @Test func `les phrases intégrées survivent à un aller-retour`() throws {
        #expect(try LecturePhrases.lire(LecturePhrases.ecrire(Phrase.integrees)) == Phrase.integrees)
    }
}

struct TirageTests {
    let phrases = ["a", "b", "c", "d"].map { Phrase(texte: $0) }

    @Test func `tout est vu avant de recommencer, sans doublon consécutif`() {
        var tirage = Tirage(phrases)
        var precedente: Phrase?
        for _ in 0..<50 {
            var tour = Set<Phrase>()
            for _ in phrases {
                let phrase = tirage.suivante()
                #expect(phrase != precedente)
                precedente = phrase
                if let phrase { tour.insert(phrase) }
            }
            #expect(tour.count == phrases.count)
        }
    }

    @Test func `une phrase ajoutée est montrée aussitôt`() {
        var tirage = Tirage(phrases)
        _ = tirage.suivante()
        let nouvelle = Phrase(texte: "e")
        let montree = tirage.remplacer(par: phrases + [nouvelle])
        #expect(montree == nouvelle)
    }

    @Test func `sans changement, rien ne bouge`() {
        var tirage = Tirage(phrases)
        _ = tirage.suivante()
        let montree = tirage.remplacer(par: phrases)
        #expect(montree == nil)
    }

    @Test func `la phrase courante supprimée est remplacée`() throws {
        var tirage = Tirage(phrases)
        let premiere = tirage.suivante()
        let courante = try #require(premiere)
        let reste = phrases.filter { $0 != courante }
        let remplacante = tirage.remplacer(par: reste)
        let montree = try #require(remplacante)
        #expect(reste.contains(montree))
    }
}
