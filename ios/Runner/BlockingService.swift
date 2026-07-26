import Foundation
import FamilyControls
import ManagedSettings
import UIKit

@available(iOS 15.0, *)
class BlockingService {
    static let shared = BlockingService()
    
    private let store = ManagedSettingsStore()
    private let center = AuthorizationCenter.shared
    private var isActive = false
    
    var onBlockedAppDetected: ((String) -> Void)?
    
    /// Request Screen Time API authorization
    func requestAuthorization(completion: @escaping (Bool) -> Void) {
        Task {
            do {
                try await center.requestAuthorization(for: .individual)
                DispatchQueue.main.async {
                    completion(self.center.authorizationStatus == .approved)
                }
            } catch {
                DispatchQueue.main.async {
                    completion(false)
                }
            }
        }
    }
    
    var authorizationStatus: AuthorizationStatus {
        return center.authorizationStatus
    }
    
    /// Start blocking applications during a focus session.
    /// `applicationTokens` should be encoded ApplicationToken data arrays (from FamilyActivityPicker).
    func startBlocking(
        applicationTokenDataList: [Data],
        categoryTokenDataList: [Data],
        isStrictMode: Bool,
        completion: @escaping (Bool) -> Void
    ) {
        requestAuthorization { [weak self] granted in
            guard let self = self, granted else {
                completion(false)
                return
            }
            
            // Decode application tokens from stored data
            var appTokens = Set<ApplicationToken>()
            for data in applicationTokenDataList {
                if let token = try? JSONDecoder().decode(ApplicationToken.self, from: data) {
                    appTokens.insert(token)
                }
            }
            
            // Decode category tokens
            var categoryTokens = Set<ActivityCategoryToken>()
            for data in categoryTokenDataList {
                if let token = try? JSONDecoder().decode(ActivityCategoryToken.self, from: data) {
                    categoryTokens.insert(token)
                }
            }
            
            // Apply shields via ManagedSettingsStore
            if !appTokens.isEmpty {
                store.shield.applications = appTokens
                store.notification.applications = appTokens
            }
            if !categoryTokens.isEmpty {
                store.shield.applicationCategories = ShieldSettings.ActivityCategoryPolicy.specific(categoryTokens)
                store.notification.applicationCategories = ShieldSettings.ActivityCategoryPolicy.specific(categoryTokens)
            }
            
            // In strict mode, do NOT allow override
            if isStrictMode {
                store.shield.overrideApplications = false
            }
            
            isActive = true
            completion(true)
        }
    }
    
    /// Stop all blocking and restore normal access
    func stopBlocking() {
        store.shield.applications = nil
        store.shield.applicationCategories = nil
        store.shield.overrideApplications = nil
        store.notification.applications = nil
        store.notification.applicationCategories = nil
        isActive = false
    }
    
    func isBlockingActive() -> Bool {
        return isActive
    }
    
    /// Toggle notification blocking
    func setNotificationBlocking(
        enabled: Bool,
        applicationTokenDataList: [Data],
        categoryTokenDataList: [Data]
    ) {
        if enabled {
            var appTokens = Set<ApplicationToken>()
            for data in applicationTokenDataList {
                if let token = try? JSONDecoder().decode(ApplicationToken.self, from: data) {
                    appTokens.insert(token)
                }
            }
            var categoryTokens = Set<ActivityCategoryToken>()
            for data in categoryTokenDataList {
                if let token = try? JSONDecoder().decode(ActivityCategoryToken.self, from: data) {
                    categoryTokens.insert(token)
                }
            }
            store.notification.applications = appTokens
            if !categoryTokens.isEmpty {
                store.notification.applicationCategories = ShieldSettings.ActivityCategoryPolicy.specific(categoryTokens)
            }
        } else {
            store.notification.applications = nil
            store.notification.applicationCategories = nil
        }
    }
    
    /// Temporarily allow access (PIN bypass)
    func reportBypass() {
        // Give 30-second override so the user can access the app after PIN entry
        store.shield.overrideApplications = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 30) { [weak self] in
            guard let self = self, self.isActive else { return }
            self.store.shield.overrideApplications = false
        }
    }
}
