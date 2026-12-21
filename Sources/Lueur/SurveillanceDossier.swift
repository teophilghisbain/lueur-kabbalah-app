import CoreServices
import Foundation

/// Prévient quand un fichier du dossier change (FSEvents).
/// Le suivi porte sur le chemin : il survit aux éditeurs qui remplacent
/// le fichier au lieu de le réécrire.
final class SurveillanceDossier {
    private let action: () -> Void
    private var flux: FSEventStreamRef?

    init?(dossier: URL, action: @escaping () -> Void) {
        self.action = action
        var contexte = FSEventStreamContext()
        // L'objet vit aussi longtemps que l'app : le pointeur non retenu reste valide.
        contexte.info = Unmanaged.passUnretained(self).toOpaque()
        // La latence regroupe les événements d'un même enregistrement.
        flux = FSEventStreamCreate(
            nil, surChangement, &contexte, [dossier.path(percentEncoded: false)] as CFArray,
            FSEventStreamEventId(kFSEventStreamEventIdSinceNow), 0.3,
            FSEventStreamCreateFlags(kFSEventStreamCreateFlagFileEvents))
        guard let flux else { return nil }
        FSEventStreamSetDispatchQueue(flux, .main)
        guard FSEventStreamStart(flux) else {
            FSEventStreamInvalidate(flux)
            FSEventStreamRelease(flux)
            return nil
        }
    }

    fileprivate func prevenir() { action() }
}

/// Fonction C appelée par FSEvents sur la file principale.
private nonisolated func surChangement(
    _: ConstFSEventStreamRef, contexte: UnsafeMutableRawPointer?, _: Int, _: UnsafeMutableRawPointer,
    _: UnsafePointer<FSEventStreamEventFlags>, _: UnsafePointer<FSEventStreamEventId>
) {
    guard let contexte else { return }
    let surveillance = Unmanaged<SurveillanceDossier>.fromOpaque(contexte).takeUnretainedValue()
    MainActor.assumeIsolated { surveillance.prevenir() }
}
