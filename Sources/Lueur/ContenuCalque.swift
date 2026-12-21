import LueurCoeur
import SwiftUI

/// Dessin du calque : symbole à gauche, phrase, lettres hébraïques à droite.
/// Encre sombre et texte ivoire : lisible sur fond clair comme sur fond sombre,
/// sans flou à recalculer en permanence.
struct ContenuCalque: View {
    let phrase: Phrase

    private let ivoire = Color(red: 1, green: 0.97, blue: 0.90)
    private let or = Color(red: 0.98, green: 0.85, blue: 0.58)
    private let encre = Color(red: 0.03, green: 0.03, blue: 0.08)

    var body: some View {
        HStack(spacing: 11) {
            if let nom = phrase.symbole, let image = Images.symbole(nom) {
                Image(nsImage: image)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 32, height: 32)
                    .foregroundStyle(or)
            }
            Text(texteDeGaucheADroite)
                .font(.system(size: 13, weight: .medium, design: .serif))
                .foregroundStyle(ivoire)
                .lineLimit(2)
                .minimumScaleFactor(0.75)
            if let lettres = phrase.lettres {
                Text(lettres)
                    .font(.custom("New Peninim MT", fixedSize: 23))
                    .foregroundStyle(or)
                    .lineLimit(1)
                    .fixedSize()
                    .environment(\.layoutDirection, .rightToLeft)
            }
        }
        .shadow(color: .black.opacity(0.6), radius: 1.5, y: 0.5)
        .padding(.horizontal, 14)
        .padding(.vertical, 9)
        .background(encre, in: contour)
        .overlay(contour.strokeBorder(.white.opacity(0.16), lineWidth: 0.5))
    }

    /// Une marque invisible en tête de ligne garde le sens du français,
    /// même si la ligne commence par un mot hébreu.
    private var texteDeGaucheADroite: String {
        phrase.texte.split(separator: "\n").map { "\u{200E}" + $0 }.joined(separator: "\n")
    }

    private var contour: RoundedRectangle { RoundedRectangle(cornerRadius: 14, style: .continuous) }
}
