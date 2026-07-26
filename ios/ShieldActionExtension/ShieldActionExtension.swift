import Foundation
import ManagedSettings
import ManagedSettingsUI

// This extension handles user actions on the shield overlay.
// When the user taps "Unlock with PIN", this extension is invoked.
// It communicates back to the main app via AppGroup UserDefaults
// to trigger the PIN dialog on the Flutter side.
//
// NOTE: This extension requires a separate Xcode target with:
//   - ShieldActionExtension capability
//   - com.apple.developer.family-controls entitlement

class OraurusShieldAction: ShieldActionExtension {
    
    override func handle(
        action: ShieldAction,
        for application: ApplicationToken,
        completionHandler: @escaping (ShieldActionResponse) -> Void
    ) {
        switch action {
        case .primaryButtonPressed:
            // User tapped "Unlock with PIN" — signal to Flutter
            UserDefaults.shared?.set(true, forKey: "pin_requested")
            UserDefaults.shared?.synchronize()
            
            // Hold the shield until Flutter responds
            // The main app will observe this flag, show PIN dialog,
            // and call reportBypass() which sets overrideApplications
            completionHandler(.defer)
            
        case .secondaryButtonPressed:
            // User tapped "Stay Focused" — keep blocking
            completionHandler(.close)
            
        @unknown default:
            completionHandler(.close)
        }
    }
    
    override func handle(
        action: ShieldAction,
        for category: ActivityCategoryToken,
        completionHandler: @escaping (ShieldActionResponse) -> Void
    ) {
        switch action {
        case .primaryButtonPressed:
            UserDefaults.shared?.set(true, forKey: "pin_requested")
            UserDefaults.shared?.synchronize()
            completionHandler(.defer)
        case .secondaryButtonPressed:
            completionHandler(.close)
        @unknown default:
            completionHandler(.close)
        }
    }
    
    override func handle(
        action: ShieldAction,
        for webDomain: WebDomainToken,
        completionHandler: @escaping (ShieldActionResponse) -> Void
    ) {
        switch action {
        case .primaryButtonPressed:
            UserDefaults.shared?.set(true, forKey: "pin_requested")
            UserDefaults.shared?.synchronize()
            completionHandler(.defer)
        case .secondaryButtonPressed:
            completionHandler(.close)
        @unknown default:
            completionHandler(.close)
        }
    }
}
