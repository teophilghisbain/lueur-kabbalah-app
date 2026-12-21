import Carbon.HIToolbox

/// Raccourci global ⌃⌥L. L'API Carbon ne réclame aucune autorisation,
/// contrairement à l'écoute générale du clavier.
final class RaccourciGlobal {
    private let action: () -> Void
    private var raccourci: EventHotKeyRef?

    /// Échoue si le raccourci ne peut pas être réservé.
    init?(action: @escaping () -> Void) {
        self.action = action
        var type = EventTypeSpec(eventClass: OSType(kEventClassKeyboard), eventKind: UInt32(kEventHotKeyPressed))
        var gestionnaire: EventHandlerRef?
        // L'objet vit aussi longtemps que l'app : le pointeur non retenu reste valide.
        let contexte = Unmanaged.passUnretained(self).toOpaque()
        guard InstallEventHandler(GetApplicationEventTarget(), surRaccourci, 1, &type, contexte, &gestionnaire) == noErr
        else { return nil }

        let identifiant = EventHotKeyID(signature: 0x4C55_4552 /* « LUER » */, id: 1)
        let etat = RegisterEventHotKey(UInt32(kVK_ANSI_L), UInt32(controlKey | optionKey), identifiant,
                                       GetApplicationEventTarget(), 0, &raccourci)
        guard etat == noErr else {
            RemoveEventHandler(gestionnaire)
            return nil
        }
    }

    fileprivate func declencher() { action() }
}

/// Fonction C appelée par Carbon, toujours sur le fil principal.
private nonisolated func surRaccourci(
    _: EventHandlerCallRef?, _: EventRef?, contexte: UnsafeMutableRawPointer?
) -> OSStatus {
    guard let contexte else { return OSStatus(eventNotHandledErr) }
    let raccourci = Unmanaged<RaccourciGlobal>.fromOpaque(contexte).takeUnretainedValue()
    MainActor.assumeIsolated { raccourci.declencher() }
    return noErr
}
