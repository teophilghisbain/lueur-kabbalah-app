import CoreGraphics

/// Décide si le pointeur est assez près du calque pour que celui-ci s'efface.
public enum Proximite {
    public static let rayon: CGFloat = 80
    /// Une fois effacé, le calque ne revient qu'un peu au-delà du rayon :
    /// il ne clignote pas quand le pointeur hésite sur la limite.
    public static let retenue: CGFloat = 12

    /// Distance du point au bord le plus proche du rectangle (0 à l'intérieur).
    public static func distance(de point: CGPoint, a cadre: CGRect) -> CGFloat {
        let dx = max(cadre.minX - point.x, 0, point.x - cadre.maxX)
        let dy = max(cadre.minY - point.y, 0, point.y - cadre.maxY)
        return hypot(dx, dy)
    }

    public static func estProche(pointeur: CGPoint, cadre: CGRect, etaitProche: Bool) -> Bool {
        distance(de: pointeur, a: cadre) < (etaitProche ? rayon + retenue : rayon)
    }
}
