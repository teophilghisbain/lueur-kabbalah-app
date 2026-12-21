import CoreGraphics

/// Coin de l'écran où se place le calque.
public enum Coin: String, CaseIterable, Sendable {
    case hautGauche, hautDroite, basGauche, basDroite

    public var libelle: String {
        switch self {
        case .hautGauche: "En haut à gauche"
        case .hautDroite: "En haut à droite"
        case .basGauche: "En bas à gauche"
        case .basDroite: "En bas à droite"
        }
    }

    /// Cadre d'un calque de `taille` donnée, placé dans ce coin de `zone`.
    /// `zone` est la partie utile de l'écran (sans Dock ni barre de menus),
    /// en coordonnées AppKit : l'origine est en bas à gauche.
    public func cadre(taille: CGSize, dans zone: CGRect, marge: CGFloat = 16) -> CGRect {
        let x = switch self {
        case .hautGauche, .basGauche: zone.minX + marge
        case .hautDroite, .basDroite: zone.maxX - marge - taille.width
        }
        let y = switch self {
        case .basGauche, .basDroite: zone.minY + marge
        case .hautGauche, .hautDroite: zone.maxY - marge - taille.height
        }
        return CGRect(origin: CGPoint(x: x, y: y), size: taille)
    }
}
