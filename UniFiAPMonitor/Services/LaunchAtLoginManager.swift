import Foundation
import ServiceManagement

enum LaunchAtLoginManager {
    private static let didApplyDefaultKey = "didApplyLaunchAtLoginDefault"
    
    static var isEnabled: Bool {
        SMAppService.mainApp.status == .enabled
    }
    
    static func setEnabled(_ enabled: Bool) throws {
        if enabled {
            try SMAppService.mainApp.register()
        } else {
            try SMAppService.mainApp.unregister()
        }
    }
    
    /// Enables launch at login on first run; afterwards the user's choice is left alone.
    static func applyDefaultIfNeeded() {
        let defaults = UserDefaults.standard
        guard !defaults.bool(forKey: didApplyDefaultKey) else { return }
        do {
            try setEnabled(true)
            defaults.set(true, forKey: didApplyDefaultKey)
        } catch {
            print("Failed to enable launch at login: \(error)")
        }
    }
}
