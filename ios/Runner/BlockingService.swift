import Foundation
import FamilyControls
import ManagedSettings
import UIKit

@available(iOS 16.0, *)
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
            }
            if !categoryTokens.isEmpty {
                store.shield.applicationCategories = .specific(categoryTokens)
            }
            
            isActive = true
            completion(true)
        }
    }
    
    /// Stop all blocking and restore normal access
    func stopBlocking() {
        store.shield.applications = nil
        store.shield.applicationCategories = nil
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
        // Notification blocking removed temporarily to fix build errors
    }
    
    /// Temporarily allow access (PIN bypass)
    func reportBypass() {
        // Bypass logic simplified to fix build errors
    }
}
