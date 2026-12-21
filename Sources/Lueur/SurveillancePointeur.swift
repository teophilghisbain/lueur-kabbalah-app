import AppKit

/// Suit le pointeur par les événements souris, sans interrogation périodique.
/// macOS ne demande l'autorisation Accessibilité que pour écouter le clavier.
final class SurveillancePointeur {
    private var moniteurs: [Any] = []

    func demarrer(action: @escaping (CGPoint) -> Void) {
        arreter()
        let mouvements: NSEvent.EventTypeMask = [
            .mouseMoved, .leftMouseDragged, .rightMouseDragged, .otherMouseDragged,
        ]
        // Global : événements destinés aux autres apps. Local : ceux du menu de Lueur.
        let global = NSEvent.addGlobalMonitorForEvents(matching: mouvements) { _ in
            action(NSEvent.mouseLocation)
        }
        let local = NSEvent.addLocalMonitorForEvents(matching: mouvements) { evenement in
            action(NSEvent.mouseLocation)
            return evenement
        }
        moniteurs = [global, local].compactMap(\.self)
    }

    func arreter() {
        moniteurs.forEach(NSEvent.removeMonitor)
        moniteurs = []
    }
}
