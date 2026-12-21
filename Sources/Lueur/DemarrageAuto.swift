import Observation
import ServiceManagement

/// Lancement à l'ouverture de session. L'état affiché est celui de macOS,
/// pas une copie : l'utilisateur peut le changer dans Réglages Système.
@Observable
final class DemarrageAuto {
    private(set) var actif = false
    private(set) var aApprouver = false
    private(set) var erreur: String?

    init() { actualiser() }

    func actualiser() {
        let etat = SMAppService.mainApp.status
        aApprouver = etat == .requiresApproval
        actif = etat == .enabled || aApprouver
    }

    func regler(_ voulu: Bool) {
        erreur = nil
        do {
            if voulu { try SMAppService.mainApp.register() } else { try SMAppService.mainApp.unregister() }
        } catch {
            erreur = "Lancement au démarrage : \(error.localizedDescription)"
        }
        actualiser()
        // Une demande d'approbation n'est pas un échec : elle a son propre message.
        if aApprouver { erreur = nil }
    }

    func ouvrirReglagesSysteme() { SMAppService.openSystemSettingsLoginItems() }
}
