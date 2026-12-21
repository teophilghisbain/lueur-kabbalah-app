import LueurCoeur
import SwiftUI

/// Panneau ouvert depuis l'icône de la barre de menus.
struct MenuLueur: View {
    let modele: ModeleApp
    @Bindable var reglages: Reglages

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            calque
            Divider()
            apparence
            Divider()
            application
            Divider()
            etat
            HStack {
                if modele.demarrage.aApprouver {
                    Button("Réglages Système…") { modele.demarrage.ouvrirReglagesSysteme() }
                }
                Spacer()
                Button("Quitter Lueur") { NSApp.terminate(nil) }
                    .keyboardShortcut("q")
            }
        }
        .padding(14)
        .frame(width: 290)
        .onReceive(NotificationCenter.default.publisher(for: NSWindow.didBecomeKeyNotification)) { _ in
            modele.demarrage.actualiser()
        }
    }

    @ViewBuilder private var calque: some View {
        Toggle(isOn: $reglages.calqueVisible) {
            HStack {
                Text("Afficher le calque")
                Spacer()
                Text("⌃⌥L").foregroundStyle(.secondary)
            }
        }
        .toggleStyle(.switch)
        Button("Phrase suivante", systemImage: "arrow.forward") { modele.phraseSuivante() }
            .disabled(!reglages.calqueVisible)
    }

    @ViewBuilder private var apparence: some View {
        LabeledContent("Coin") {
            Picker("Coin", selection: $reglages.coin) {
                ForEach(Coin.allCases, id: \.self) { Text($0.libelle) }
            }
            .labelsHidden()
        }
        LabeledContent("Opacité") {
            HStack {
                Slider(value: $reglages.opacite, in: Reglages.opacites) { Text("Opacité") }
                    .labelsHidden()
                Text(reglages.opacite, format: .percent.precision(.fractionLength(0)))
                    .monospacedDigit()
                    .frame(width: 42, alignment: .trailing)
            }
        }
        LabeledContent("Changer après") {
            Picker("Changer après", selection: $reglages.intervalle) {
                ForEach(Reglages.intervalles, id: \.self) { Text(libelle($0)) }
            }
            .labelsHidden()
        }
    }

    @ViewBuilder private var application: some View {
        Button("Ouvrir le fichier de phrases", systemImage: "doc.text") { modele.ouvrirFichier() }
        Toggle("Lancer au démarrage", isOn: Binding {
            modele.demarrage.actif
        } set: {
            modele.demarrage.regler($0)
        })
    }

    /// Premier problème à signaler, sinon le nombre de phrases.
    /// La place de deux lignes est toujours réservée : la fenêtre de MenuBarExtra
    /// ne se réduit pas quand son contenu raccourcit, le menu garde donc une hauteur fixe.
    private var etat: some View {
        let probleme = modele.demarrage.erreur
            ?? (modele.demarrage.aApprouver ? "macOS attend votre accord pour le lancement au démarrage." : nil)
            ?? modele.erreurPhrases
            ?? modele.erreurRaccourci
        return Label(probleme ?? "\(modele.nombrePhrases) phrases chargées",
                     systemImage: probleme == nil ? "checkmark.circle" : "exclamationmark.triangle")
            .font(.caption)
            .foregroundStyle(.secondary)
            .lineLimit(2, reservesSpace: true)
            .fixedSize(horizontal: false, vertical: true)
            .help(probleme ?? "")
    }

    private func libelle(_ secondes: TimeInterval) -> String {
        switch secondes {
        case ..<60: "\(Int(secondes)) secondes"
        case 60: "1 minute"
        case 3600: "1 heure"
        default: "\(Int(secondes / 60)) minutes"
        }
    }
}
