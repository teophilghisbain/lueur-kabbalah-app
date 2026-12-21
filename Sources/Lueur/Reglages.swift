import Foundation
import LueurCoeur
import Observation

/// Réglages de l'utilisateur, conservés dans UserDefaults.
@Observable
final class Reglages {
    enum Changement { case visibilite, coin, opacite, intervalle }

    static let opacites = 0.15...0.80
    /// Intervalles proposés, en secondes.
    static let intervalles: [TimeInterval] = [30, 60, 300, 600, 900, 1800, 3600]

    @ObservationIgnored var auChangement: (Changement) -> Void = { _ in }
    @ObservationIgnored private let stock: UserDefaults

    var calqueVisible: Bool { didSet { noter(calqueVisible, "calqueVisible", .visibilite) } }
    var coin: Coin { didSet { noter(coin.rawValue, "coin", .coin) } }
    var opacite: Double { didSet { noter(opacite, "opacite", .opacite) } }
    var intervalle: TimeInterval { didSet { noter(intervalle, "intervalle", .intervalle) } }

    init(stock: UserDefaults = .standard) {
        self.stock = stock
        calqueVisible = stock.object(forKey: "calqueVisible") as? Bool ?? true
        coin = stock.string(forKey: "coin").flatMap(Coin.init) ?? .basDroite
        let opacite = stock.object(forKey: "opacite") as? Double ?? 0.35
        self.opacite = min(max(opacite, Self.opacites.lowerBound), Self.opacites.upperBound)
        let intervalle = stock.object(forKey: "intervalle") as? Double ?? 300
        self.intervalle = Self.intervalles.contains(intervalle) ? intervalle : 300
    }

    private func noter(_ valeur: Any, _ cle: String, _ changement: Changement) {
        stock.set(valeur, forKey: cle)
        auChangement(changement)
    }
}
