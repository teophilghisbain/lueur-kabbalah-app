// Produit les images du README à partir des vraies vues de Lueur.
// Se lance avec design/captures.sh, qui le compile avec les sources de l'app.
import AppKit
import LueurCoeur
import SwiftUI

@main
enum Captures {
    static func main() async throws {
        let sortie = URL(filePath: CommandLine.arguments[1], directoryHint: .isDirectory)
        let app = NSApplication.shared
        app.setActivationPolicy(.accessory)

        guard let url = Bundle.main.url(forResource: "phrases", withExtension: "json") else {
            fatalError("phrases.json est absent du paquet de capture.")
        }
        let phrases = try LecturePhrases.lire(Data(contentsOf: url))
        func phrase(_ debut: String) -> Phrase {
            guard let trouvee = phrases.first(where: { $0.texte.hasPrefix(debut) }) else {
                fatalError("Phrase introuvable : \(debut)")
            }
            return trouvee
        }

        try enregistrer(Bureau(phrase: phrase("La chance marche")), dans: sortie, nom: "hero")
        try enregistrer(Galerie(phrases: [
            phrase("L’abondance coule"), phrase("Yessod"), phrase("J’accueille"),
            phrase("Ta prospérité"), phrase("Une lumière"), phrase("Keter"),
        ]), dans: sortie, nom: "gallery")
        try enregistrer(Opacites(phrase: phrase("Je fais confiance")), dans: sortie, nom: "opacity")

        let modele = ModeleApp()
        modele.demarrer()
        for (nom, apparence) in [("menu-light", NSAppearance.Name.aqua), ("menu-dark", .darkAqua)] {
            try await capturerMenu(modele, apparence: apparence, dans: sortie, nom: nom)
        }
    }

    static func enregistrer(_ vue: some View, dans dossier: URL, nom: String) throws {
        let rendu = ImageRenderer(content: vue)
        rendu.scale = 2
        guard let image = rendu.cgImage else { fatalError("Rendu impossible : \(nom)") }
        try ecrire(NSBitmapImageRep(cgImage: image), dans: dossier, nom: nom)
    }

    static func ecrire(_ image: NSBitmapImageRep, dans dossier: URL, nom: String) throws {
        guard let png = image.representation(using: .png, properties: [:]) else { fatalError("PNG impossible : \(nom)") }
        try png.write(to: dossier.appending(path: "\(nom).png"))
        print("\(nom).png")
    }

    /// Le menu contient des contrôles AppKit, qu'ImageRenderer ne sait pas dessiner :
    /// il passe donc par une vraie fenêtre, placée hors de l'écran.
    static func capturerMenu(
        _ modele: ModeleApp, apparence: NSAppearance.Name, dans dossier: URL, nom: String
    ) async throws {
        let vue = NSHostingView(rootView: MenuLueur(modele: modele, reglages: modele.reglages)
            .background(Color(nsColor: .windowBackgroundColor), in: .rect(cornerRadius: 14))
            .environment(\.controlActiveState, .key))
        let fenetre = FenetreActive(contentRect: CGRect(origin: CGPoint(x: -5000, y: -5000), size: vue.fittingSize),
                                    styleMask: .borderless, backing: .buffered, defer: false)
        fenetre.isReleasedWhenClosed = false
        fenetre.isOpaque = false
        fenetre.backgroundColor = .clear
        fenetre.appearance = NSAppearance(named: apparence)
        fenetre.contentView = vue
        fenetre.orderFrontRegardless()
        try await Task.sleep(for: .milliseconds(500))
        let taille = vue.bounds.size
        guard let image = NSBitmapImageRep(
            bitmapDataPlanes: nil, pixelsWide: Int(taille.width * 2), pixelsHigh: Int(taille.height * 2),
            bitsPerSample: 8, samplesPerPixel: 4, hasAlpha: true, isPlanar: false,
            colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)
        else { fatalError("Rendu impossible : \(nom)") }
        image.size = taille
        vue.cacheDisplay(in: vue.bounds, to: image)
        fenetre.orderOut(nil)
        try ecrire(image, dans: dossier, nom: nom)
    }
}

/// Se déclare active sans prendre le focus : les contrôles gardent leur couleur d'accentuation.
private final class FenetreActive: NSWindow {
    override var isKeyWindow: Bool { true }
    override var isMainWindow: Bool { true }
    // Sélecteur privé d'AppKit, sans quoi l'interrupteur reste gris. Sert aux captures, jamais dans l'app.
    @objc(hasKeyAppearance) var apparenceActive: Bool { true }
}

/// Le calque à la taille que lui donne l'app.
private struct Calque: View {
    let phrase: Phrase
    var opacite = 1.0

    var body: some View {
        ContenuCalque(phrase: phrase)
            .frame(maxWidth: ControleurCalque.tailleMax.width, maxHeight: ControleurCalque.tailleMax.height)
            .compositingGroup()
            .opacity(opacite)
    }
}

private let crepuscule = LinearGradient(
    colors: [Color(red: 0.13, green: 0.16, blue: 0.36), Color(red: 0.45, green: 0.33, blue: 0.52),
             Color(red: 0.93, green: 0.66, blue: 0.50)],
    startPoint: .topLeading, endPoint: .bottomTrailing)

/// Coin d'un bureau fictif, avec une fenêtre de travail et le calque.
private struct Bureau: View {
    let phrase: Phrase

    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            crepuscule
            fenetre.padding(.leading, 60).padding(.trailing, 150).padding(.top, 44).padding(.bottom, 104)
            Calque(phrase: phrase, opacite: Reglages.opacites.upperBound)
                .fixedSize()
                .padding(16)
        }
        .frame(width: 820, height: 420)
    }

    private var fenetre: some View {
        VStack(alignment: .leading, spacing: 13) {
            HStack(spacing: 7) {
                ForEach([Color.red, .yellow, .green], id: \.self) { Circle().fill($0.opacity(0.75)).frame(width: 11) }
            }
            .frame(height: 11)
            .padding(.bottom, 8)
            ForEach([0.42, 0.86, 0.78, 0.9, 0.55, 0.82, 0.7], id: \.self) { largeur in
                Capsule().fill(.black.opacity(largeur == 0.42 ? 0.35 : 0.12))
                    .frame(width: 560 * largeur, height: largeur == 0.42 ? 12 : 8)
            }
            Spacer(minLength: 0)
        }
        .padding(18)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .background(Color(white: 0.97), in: .rect(cornerRadius: 12))
        .compositingGroup()
        .shadow(color: .black.opacity(0.3), radius: 18, y: 8)
    }
}

private struct Galerie: View {
    let phrases: [Phrase]

    var body: some View {
        Grid(horizontalSpacing: 24, verticalSpacing: 20) {
            ForEach(0..<phrases.count / 2, id: \.self) { rang in
                GridRow {
                    Calque(phrase: phrases[rang * 2]).frame(width: 330)
                    Calque(phrase: phrases[rang * 2 + 1]).frame(width: 330)
                }
            }
        }
        .padding(32)
        .background(crepuscule)
    }
}

/// Opacités minimale, par défaut et maximale, sur fond clair et sur fond sombre.
private struct Opacites: View {
    let phrase: Phrase

    var body: some View {
        HStack(spacing: 0) {
            colonne(fond: Color(white: 0.96), texte: .black)
            colonne(fond: Color(white: 0.13), texte: .white)
        }
    }

    private func colonne(fond: Color, texte: Color) -> some View {
        VStack(spacing: 18) {
            ForEach([Reglages.opacites.lowerBound, 0.35, Reglages.opacites.upperBound], id: \.self) { valeur in
                HStack(spacing: 14) {
                    Text(valeur, format: .percent.precision(.fractionLength(0)))
                        .font(.system(size: 13, weight: .medium)).monospacedDigit()
                        .foregroundStyle(texte.opacity(0.6))
                        .frame(width: 42, alignment: .trailing)
                    Calque(phrase: phrase, opacite: valeur).frame(width: 320)
                }
            }
        }
        .padding(24)
        .background(fond)
    }
}
