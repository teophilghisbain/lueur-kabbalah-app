import AppKit
import LueurCoeur
import Observation

/// Chef d'orchestre : relie réglages, phrases, calque, minuteur et raccourci.
@Observable
final class ModeleApp {
    let reglages = Reglages()
    let demarrage = DemarrageAuto()
    /// Problèmes montrés discrètement dans le menu.
    private(set) var erreurPhrases: String?
    private(set) var erreurRaccourci: String?
    private(set) var nombrePhrases = Phrase.integrees.count

    @ObservationIgnored private var tirage = Tirage(Phrase.integrees)
    @ObservationIgnored private let fichier = FichierPhrases()
    @ObservationIgnored private let calque = ControleurCalque()
    @ObservationIgnored private let minuteur = Minuteur()
    @ObservationIgnored private var raccourci: RaccourciGlobal?
    @ObservationIgnored private var surveillance: SurveillanceDossier?
    @ObservationIgnored private var ecranEnVeille = false

    func demarrer() {
        fichier.installer()
        recharger()
        surveillance = SurveillanceDossier(dossier: fichier.dossier) { [weak self] in self?.recharger() }
        if surveillance == nil {
            erreurPhrases = "Le suivi du fichier est indisponible : relancez Lueur après une modification."
        }

        raccourci = RaccourciGlobal { [weak self] in self?.reglages.calqueVisible.toggle() }
        if raccourci == nil { erreurRaccourci = "Le raccourci ⌃⌥L est déjà pris par une autre app." }

        calque.coin = reglages.coin
        calque.opacite = reglages.opacite
        reglages.auChangement = { [weak self] in self?.appliquer($0) }
        observerVeille()
        if tirage.courante == nil { phraseSuivante() }
        appliquer(.visibilite)
    }

    func phraseSuivante() {
        guard let phrase = tirage.suivante() else { return }
        calque.montrer(phrase)
        reglerMinuteur()
    }

    func ouvrirFichier() {
        do {
            try fichier.ouvrir()
        } catch {
            erreurPhrases = "Impossible d'ouvrir le fichier : \(error.localizedDescription)"
        }
    }

    private func appliquer(_ changement: Reglages.Changement) {
        switch changement {
        case .visibilite:
            calque.estVisible = reglages.calqueVisible
            reglerMinuteur()
        case .coin: calque.coin = reglages.coin
        case .opacite: calque.opacite = reglages.opacite
        case .intervalle: reglerMinuteur()
        }
    }

    /// Un seul minuteur, arrêté dès que personne ne peut voir le calque.
    private func reglerMinuteur() {
        guard reglages.calqueVisible, !ecranEnVeille else { return minuteur.arreter() }
        minuteur.demarrer(intervalle: reglages.intervalle) { [weak self] in self?.phraseSuivante() }
    }

    /// En cas d'erreur, les dernières phrases valides restent en service.
    private func recharger() {
        Images.oublierSymboles()
        do {
            let phrases = try fichier.lire()
            nombrePhrases = phrases.count
            if let phrase = tirage.remplacer(par: phrases) {
                calque.montrer(phrase)
                reglerMinuteur()
            }
            erreurPhrases = nil
        } catch {
            erreurPhrases = error.message
        }
    }

    private func observerVeille() {
        let centre = NSWorkspace.shared.notificationCenter
        for (nom, veille) in [(NSWorkspace.screensDidSleepNotification, true),
                              (NSWorkspace.screensDidWakeNotification, false)] {
            centre.addObserver(forName: nom, object: nil, queue: .main) { [weak self] _ in
                MainActor.assumeIsolated {
                    self?.ecranEnVeille = veille
                    self?.reglerMinuteur()
                }
            }
        }
    }
}
