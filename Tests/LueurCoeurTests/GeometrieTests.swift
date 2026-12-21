import CoreGraphics
import LueurCoeur
import Testing

struct GeometrieTests {
    // Écran secondaire décalé, avec Dock en bas et barre de menus en haut.
    let zone = CGRect(x: 100, y: 70, width: 1000, height: 700)
    let taille = CGSize(width: 300, height: 50)

    @Test(arguments: [
        (Coin.basDroite, CGPoint(x: 784, y: 86)),
        (.basGauche, CGPoint(x: 116, y: 86)),
        (.hautDroite, CGPoint(x: 784, y: 704)),
        (.hautGauche, CGPoint(x: 116, y: 704)),
    ])
    func `chaque coin respecte la marge de 16 px`(coin: Coin, origine: CGPoint) {
        #expect(coin.cadre(taille: taille, dans: zone) == CGRect(origin: origine, size: taille))
    }

    @Test(arguments: [
        (CGPoint(x: 50, y: 20), 0.0),
        (CGPoint(x: -30, y: 20), 30),
        (CGPoint(x: 50, y: 100), 60),
        (CGPoint(x: 103, y: 44), 5),
    ] as [(CGPoint, CGFloat)])
    func `distance au bord du calque`(point: CGPoint, attendue: CGFloat) {
        #expect(Proximite.distance(de: point, a: CGRect(x: 0, y: 0, width: 100, height: 40)) == attendue)
    }

    @Test(arguments: [
        (79.0, false, true), (80, false, false),
        (85, true, true), (92, true, false),
    ] as [(CGFloat, Bool, Bool)])
    func `seuil de 80 px avec retenue`(ecart: CGFloat, etaitProche: Bool, attendu: Bool) {
        let cadre = CGRect(x: 0, y: 0, width: 100, height: 40)
        let pointeur = CGPoint(x: 100 + ecart, y: 20)
        #expect(Proximite.estProche(pointeur: pointeur, cadre: cadre, etaitProche: etaitProche) == attendu)
    }
}
