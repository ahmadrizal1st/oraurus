import Foundation
import ManagedSettings
import ManagedSettingsUI
import UIKit

// This extension customizes the appearance of the shield overlay
// shown when a user tries to open a blocked application.
//
// NOTE: This extension requires a separate Xcode target with:
//   - ShieldConfigurationExtension capability
//   - com.apple.developer.family-controls entitlement

class OraurusShieldConfiguration: ShieldConfigurationDataSource {
    
    override func configure(
        category: ActivityCategoryToken
    ) -> ShieldConfiguration {
        return createConfiguration(subtitle: "This category is blocked during your focus session on Oraurus.")
    }
    
    override func configure(
        application: ApplicationToken
    ) -> ShieldConfiguration {
        return createConfiguration(subtitle: "This app is blocked during your focus session on Oraurus.")
    }
    
    override func configure(
        webDomain: WebDomainToken
    ) -> ShieldConfiguration {
        return createConfiguration(subtitle: "This website is blocked during your focus session on Oraurus.")
    }
    
    private func createConfiguration(subtitle: String) -> ShieldConfiguration {
        let primaryButtonColor = UIColor(red: 0.957, green: 0.624, blue: 0.224, alpha: 1.0) // warmAmber
        
        return ShieldConfiguration(
            backgroundBlurStyle: .dark,
            backgroundColor: UIColor(red: 0.059, green: 0.220, blue: 0.165, alpha: 0.95),
            icon: UIImage(named: "shield_icon"),
            title: ShieldConfiguration.Label(
                text: "🔒 Focus Mode Active",
                color: .white
            ),
            subtitle: ShieldConfiguration.Label(
                text: subtitle,
                color: UIColor(white: 0.75, alpha: 1.0)
            ),
            primaryButtonLabel: ShieldConfiguration.Label(
                text: "Unlock with PIN",
                color: .white
            ),
            primaryButtonBackgroundColor: primaryButtonColor,
            secondaryButtonLabel: ShieldConfiguration.Label(
                text: "Stay Focused",
                color: UIColor(white: 0.6, alpha: 1.0)
            )
        )
    }
}
