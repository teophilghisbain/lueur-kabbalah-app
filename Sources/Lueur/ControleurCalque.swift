import AppKit
import LueurCoeur
import SwiftUI

/// Place le calque, le fait apparaître et disparaître, et change sa phrase.
final class ControleurCalque {
    static let tailleMax = CGSize(width: 320, height: 60)

    var estVisible = false { didSet { if estVisible != oldValue { basculer() } } }
    var coin = Coin.basDroite { didSet { repositionner() } }
    var opacite = 0.35 { didSet { actualiser(duree: 0) } }

    private let panneau = PanneauCalque()
    private let hote = NSHostingController(rootView: ContenuCalque(phrase: Phrase(texte: "")))
    private let pointeur = SurveillancePointeur()
    private var pointeurProche = false
    /// Phrase à installer dès que le calque sera entièrement effacé.
    private var phraseEnAttente: Phrase?
    /// Numéro de la dernière animation : les fins d'animations interrompues sont ignorées.
    private var animation = 0

    init() {
        hote.sizingOptions = []
        panneau.contentView = hote.view
        observerEcrans()
    }

    func montrer(_ phrase: Phrase) {
        phraseEnAttente = phrase
        actualiser(duree: 0.4)
    }

    // MARK: - Apparition et effacement

    private func basculer() {
        if estVisible {
            pointeur.demarrer { [weak self] in self?.suivre($0) }
            repositionner()
            panneau.orderFrontRegardless()
        } else {
            // Masqué, le calque n'écoute plus la souris.
            pointeur.arreter()
        }
        actualiser(duree: 0.25)
    }

    private func suivre(_ position: CGPoint) {
        let proche = Proximite.estProche(pointeur: position, cadre: panneau.frame, etaitProche: pointeurProche)
        guard proche != pointeurProche else { return }
        pointeurProche = proche
        actualiser(duree: proche ? 0.18 : 0.35)
    }

    /// Mène l'opacité vers la valeur voulue par l'état actuel, depuis où qu'elle en soit.
    private func actualiser(duree: TimeInterval) {
        let montre = estVisible && !pointeurProche && phraseEnAttente == nil
        let cible = montre ? opacite : 0
        let immediat = NSWorkspace.shared.accessibilityDisplayShouldReduceMotion || panneau.alphaValue == cible
        animation += 1
        let numero = animation
        NSAnimationContext.runAnimationGroup { contexte in
            contexte.duration = immediat ? 0 : duree
            contexte.timingFunction = CAMediaTimingFunction(name: .easeOut)
            panneau.animator().alphaValue = cible
        } completionHandler: { [weak self] in
            MainActor.assumeIsolated {
                guard let self, self.animation == numero else { return }
                self.terminer()
            }
        }
    }

    private func terminer() {
        if let phrase = phraseEnAttente {
            phraseEnAttente = nil
            hote.rootView = ContenuCalque(phrase: phrase)
            repositionner()
            actualiser(duree: 0.6)
        } else if !estVisible {
            panneau.orderOut(nil)
        }
    }

    // MARK: - Position

    private func repositionner() {
        // Premier écran de la liste : celui de la barre de menus, stable quel que soit le focus.
        guard let ecran = NSScreen.screens.first else { return }
        let ideale = hote.sizeThatFits(in: Self.tailleMax)
        let taille = CGSize(width: min(ideale.width.rounded(.up), Self.tailleMax.width),
                            height: min(ideale.height.rounded(.up), Self.tailleMax.height))
        panneau.setFrame(coin.cadre(taille: taille, dans: ecran.visibleFrame), display: true)
        // Le calque a pu venir sous un pointeur immobile, ou s'en éloigner.
        if estVisible { suivre(NSEvent.mouseLocation) }
    }

    /// Résolution, écran branché ou débranché, Dock déplacé, changement de bureau.
    private func observerEcrans() {
        let sources = [
            (NotificationCenter.default, NSApplication.didChangeScreenParametersNotification),
            (NSWorkspace.shared.notificationCenter, NSWorkspace.activeSpaceDidChangeNotification),
        ]
        for (centre, nom) in sources {
            centre.addObserver(forName: nom, object: nil, queue: .main) { [weak self] _ in
                MainActor.assumeIsolated { self?.repositionner() }
            }
        }
    }
}
