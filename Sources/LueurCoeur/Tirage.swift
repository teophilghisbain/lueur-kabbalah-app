/// Tire les phrases au hasard, sans répétition tant que toutes n'ont pas été vues.
public struct Tirage: Sendable {
    public private(set) var phrases: [Phrase]
    public private(set) var courante: Phrase?
    private var restantes: [Phrase] = []

    public init(_ phrases: [Phrase]) { self.phrases = phrases }

    public mutating func suivante(avec hasard: inout some RandomNumberGenerator) -> Phrase? {
        if restantes.isEmpty {
            restantes = phrases.shuffled(using: &hasard)
            // Évite deux fois la même phrase de suite entre deux tours.
            if restantes.count > 1, restantes.last == courante { restantes.swapAt(0, restantes.count - 1) }
        }
        courante = restantes.popLast()
        return courante
    }

    public mutating func suivante() -> Phrase? {
        var hasard = SystemRandomNumberGenerator()
        return suivante(avec: &hasard)
    }

    /// Adopte une nouvelle liste. Renvoie la phrase à montrer tout de suite :
    /// la première ajoutée ou modifiée, sinon une autre si la courante a disparu.
    public mutating func remplacer(par nouvelles: [Phrase]) -> Phrase? {
        guard nouvelles != phrases else { return nil }
        let anciennes = Set(phrases)
        phrases = nouvelles
        restantes = []
        if let ajoutee = nouvelles.first(where: { !anciennes.contains($0) }) {
            courante = ajoutee
            return ajoutee
        }
        if let courante, nouvelles.contains(courante) { return nil }
        return suivante()
    }
}
