import AppKit

/// Fenêtre du calque : flottante, transparente aux clics, jamais active.
final class PanneauCalque: NSPanel {
    init() {
        super.init(contentRect: .zero, styleMask: [.borderless, .nonactivatingPanel],
                   backing: .buffered, defer: true)
        // Au-dessus des apps et du Dock, mais sous les menus déroulants.
        level = .statusBar
        collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary, .stationary, .ignoresCycle]
        ignoresMouseEvents = true
        // NSPanel se masque par défaut quand son app est inactive, or Lueur l'est toujours.
        hidesOnDeactivate = false
        isReleasedWhenClosed = false
        isOpaque = false
        backgroundColor = .clear
        hasShadow = false
        animationBehavior = .none
        alphaValue = 0
        title = "Lueur"
    }

    override var canBecomeKey: Bool { false }
    override var canBecomeMain: Bool { false }
}
