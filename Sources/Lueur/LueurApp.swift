import SwiftUI

@main
struct LueurApp: App {
    @NSApplicationDelegateAdaptor private var delegue: DelegueApp

    var body: some Scene {
        MenuBarExtra {
            MenuLueur(modele: delegue.modele, reglages: delegue.modele.reglages)
        } label: {
            Image(nsImage: Images.barreDeMenus)
                .accessibilityLabel("Lueur")
        }
        .menuBarExtraStyle(.window)
    }
}

final class DelegueApp: NSObject, NSApplicationDelegate {
    let modele = ModeleApp()

    func applicationDidFinishLaunching(_ notification: Notification) {
        modele.demarrer()
    }
}
