import Foundation
import DeviceActivity
import ManagedSettings

// This extension runs as a separate process in the background.
// It monitors device activity during focus sessions and detects
// when the user attempts to open a blocked application.
//
// The schedule is set by BlockingService.startBlocking() via
// DeviceActivitySchedule. When the user crosses the shield boundary
// (tries to open a blocked app), the system automatically shows the
// shield (ShieldConfigurationExtension). This extension receives
// interval events for monitoring.
//
// NOTE: This extension requires a separate Xcode target with:
//   - DeviceActivityMonitorExtension capability
//   - com.apple.developer.family-controls entitlement

class OraurusDeviceActivityMonitor: DeviceActivityMonitor {
    
    override func intervalDidStart(for activity: DeviceActivityName) {
        super.intervalDidStart(for: activity)
        // Session started — monitoring is active
        // The system handles shielding automatically via ShieldConfigurationExtension
    }
    
    override func intervalDidEnd(for activity: DeviceActivityName) {
        super.intervalDidEnd(for: activity)
        // Session ended — stop monitoring
        let store = ManagedSettingsStore()
        store.shield.applications = nil
        store.shield.applicationCategories = nil
    }
    
    override func eventDidReachThreshold(
        _ event: DeviceActivityEvent,
        activity: DeviceActivityName
    ) {
        super.eventDidReachThreshold(event, activity: activity)
        // A threshold was reached (e.g., multiple bypass attempts).
        // The native side can communicate back to Flutter via
        // UserDefaults or AppGroup shared container.
        UserDefaults.shared?.set(true, forKey: "threshold_reached")
    }
}

extension UserDefaults {
    static let appGroupSuiteName = "group.com.oraurus.app"
    
    static var shared: UserDefaults? {
        return UserDefaults(suiteName: appGroupSuiteName)
    }
}
