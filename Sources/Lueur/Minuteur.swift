import Foundation

/// Minuteur répétitif avec tolérance, pour laisser macOS regrouper les réveils.
final class Minuteur {
    private var timer: Timer?

    func demarrer(intervalle: TimeInterval, action: @escaping @MainActor () -> Void) {
        arreter()
        let timer = Timer(timeInterval: intervalle, repeats: true) { _ in
            MainActor.assumeIsolated { action() }
        }
        timer.tolerance = intervalle * 0.1
        RunLoop.main.add(timer, forMode: .common)
        self.timer = timer
    }

    func arreter() {
        timer?.invalidate()
        timer = nil
    }
}
