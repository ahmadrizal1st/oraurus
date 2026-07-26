import Flutter
import UIKit
import FamilyControls

@main
@objc class AppDelegate: FlutterAppDelegate {
    
    private let CHANNEL = "com.oraurus.app/blocking"
    private var blockingService: BlockingService?
    private var eventChannel: FlutterEventChannel?
    private var eventSink: FlutterEventSink?
    private var pinPollingTimer: Timer?
    
    override func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        GeneratedPluginRegistrant.register(with: self)
        
        let controller = window?.rootViewController as! FlutterViewController
        let channel = FlutterMethodChannel(
            name: CHANNEL,
            binaryMessenger: controller.binaryMessenger
        )
        
        // Event channel for native → Flutter communication (blocked app detections)
        eventChannel = FlutterEventChannel(
            name: "\(CHANNEL)/events",
            binaryMessenger: controller.binaryMessenger
        )
        eventChannel?.setStreamHandler(BlockingEventStreamHandler())
        
        blockingService = BlockingService.shared
        
        channel.setMethodCallHandler { [weak self] (call, result) in
            guard let self = self else { return }
            
            switch call.method {
            case "startBlocking":
                let isStrictMode = (call.arguments as? [String: Any])?["isStrictMode"] as? Bool ?? false
                
                let storedAppTokenData = UserDefaults.shared?.array(forKey: "oraurus_app_tokens") as? [Data] ?? []
                let storedCatTokenData = UserDefaults.shared?.array(forKey: "oraurus_cat_tokens") as? [Data] ?? []
                
                self.blockingService?.startBlocking(
                    applicationTokenDataList: storedAppTokenData,
                    categoryTokenDataList: storedCatTokenData,
                    isStrictMode: isStrictMode
                ) { success in
                    result(success)
                }
                
                // Start polling for PIN requests from ShieldActionExtension
                self._startPollingForPinRequest()
                
            case "stopBlocking":
                self.blockingService?.stopBlocking()
                self._stopPollingForPinRequest()
                result(true)
                
            case "isBlockingActive":
                result(self.blockingService?.isBlockingActive() ?? false)
                
            case "requestAuthorization":
                self.blockingService?.requestAuthorization { granted in
                    result(granted)
                }
                
            case "getAuthorizationStatus":
                if #available(iOS 16.0, *) {
                    result(self.blockingService?.authorizationStatus.rawValue ?? 0)
                } else {
                    result(0)
                }
                
            case "setNotificationBlocking":
                let enabled = (call.arguments as? [String: Any])?["enabled"] as? Bool ?? false
                // iOS reads blocked tokens from UserDefaults (pre-set via FamilyActivityPicker)
                let storedAppTokenData = UserDefaults.shared?.array(forKey: "oraurus_app_tokens") as? [Data] ?? []
                let storedCatTokenData = UserDefaults.shared?.array(forKey: "oraurus_cat_tokens") as? [Data] ?? []
                
                self.blockingService?.setNotificationBlocking(
                    enabled: enabled,
                    applicationTokenDataList: storedAppTokenData,
                    categoryTokenDataList: storedCatTokenData
                )
                result(true)
                
            case "reportBypass":
                self.blockingService?.reportBypass()
                result(true)
                
            case "requestFamilyActivityPicker":
                self._presentFamilyActivityPicker(from: controller) { success in
                    result(success)
                }
                
            case "getInstalledApps":
                // iOS does not expose installed app list without private APIs
                result([])
                
            default:
                result(FlutterMethodNotImplemented)
            }
        }
        
        return super.application(application, didFinishLaunchingWithOptions: launchOptions)
    }
    
    // MARK: - FamilyActivityPicker
    
    private func _presentFamilyActivityPicker(
        from viewController: UIViewController,
        completion: @escaping (Bool) -> Void
    ) {
        if #available(iOS 16.0, *) {
            let picker = FamilyActivityPicker(selection: .constant(Set<ApplicationToken>()))
            viewController.present(picker, animated: true) {
                completion(true)
            }
        } else {
            completion(false)
        }
    }
    
    // MARK: - ShieldActionExtension Polling
    
    private func _startPollingForPinRequest() {
        _stopPollingForPinRequest()
        pinPollingTimer = Timer.scheduledTimer(withTimeInterval: 2.0, repeats: true) { [weak self] _ in
            guard let self = self else { return }
            
            if UserDefaults.shared?.bool(forKey: "pin_requested") == true {
                UserDefaults.shared?.set(false, forKey: "pin_requested")
                UserDefaults.shared?.synchronize()
                
                // Notify Flutter that a blocked app was detected
                self.eventSink?([
                    "event": "blocked_app_opened",
                    "packageOrDomain": "",
                    "appName": "Blocked App",
                    "timestamp": Date().timeIntervalSince1970
                ])
            }
        }
    }
    
    private func _stopPollingForPinRequest() {
        pinPollingTimer?.invalidate()
        pinPollingTimer = nil
    }
}

// MARK: - Event Stream Handler

class BlockingEventStreamHandler: NSObject, FlutterStreamHandler {
    func onListen(withArguments arguments: Any?, eventSink events: @escaping FlutterEventSink) -> FlutterError? {
        (UIApplication.shared.delegate as? AppDelegate)?.eventSink = events
        return nil
    }
    
    func onCancel(withArguments arguments: Any?) -> FlutterError? {
        (UIApplication.shared.delegate as? AppDelegate)?.eventSink = nil
        return nil
    }
}

// MARK: - UserDefaults AppGroup

extension UserDefaults {
    static let appGroupSuiteName = "group.com.oraurus.app"
    
    static var shared: UserDefaults? {
        return UserDefaults(suiteName: appGroupSuiteName)
    }
}
