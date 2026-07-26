import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import '../../features/blocklist/domain/blocked_item.dart';

class BlockedAppEvent {
  final String packageOrDomain;
  final String appName;
  final DateTime timestamp;

  const BlockedAppEvent({
    required this.packageOrDomain,
    required this.appName,
    required this.timestamp,
  });
}

abstract class BlockingService {
  Future<void> startBlocking({
    required List<BlockedItem> itemsToBlock,
    required Duration duration,
    required bool isStrictMode,
  });

  Future<void> stopBlocking();

  Future<bool> isBlockingActive();

  Future<List<BlockedItem>> getInstalledApps();

  Future<void> setNotificationBlocking({required bool enabled});

  Stream<BlockedAppEvent> get onBlockedAppOpened;

  Future<void> reportBypass(String packageOrDomain);

  /// Check whether usage-stats permission is granted (Android). Always true on non-Android.
  Future<bool> hasUsageStatsPermission();

  /// Check whether overlay permission is granted (Android). Always true on non-Android.
  Future<bool> hasOverlayPermission();

  /// Open system settings so the user can grant usage-stats access.
  Future<void> requestUsageStatsPermission();

  /// Open system settings so the user can grant overlay permission.
  Future<void> requestOverlayPermission();

  /// Check whether battery optimisation is exempted (Android). Always true on non-Android.
  Future<bool> isIgnoringBatteryOptimizations();

  /// Request battery optimisation exemption (Android).
  Future<void> requestBatteryOptimizationExemption();
}

class NativeBlockingService implements BlockingService {
  static const _channel = MethodChannel('com.oraurus.app/blocking');
  static const _eventChannel = EventChannel('com.oraurus.app/blocking/events');

  final _eventController = StreamController<BlockedAppEvent>.broadcast();
  bool _isActive = false;
  List<String> _currentBlockedPackages = [];
  StreamSubscription<dynamic>? _nativeEventSub;

  NativeBlockingService() {
    _listenToNativeEvents();
  }

  void _listenToNativeEvents() {
    _nativeEventSub = _eventChannel.receiveBroadcastStream().listen(
      (data) {
        if (data is Map) {
          final event = data['event'] as String?;
          if (event == 'blocked_app_opened') {
            _eventController.add(BlockedAppEvent(
              packageOrDomain: data['packageOrDomain'] as String? ?? '',
              appName: data['appName'] as String? ?? 'Blocked App',
              timestamp: DateTime.fromMillisecondsSinceEpoch(
                ((data['timestamp'] as num?)?.toDouble() ?? 0).toInt() * 1000,
              ),
            ));
          }
        }
      },
      onError: (e) {
        debugPrint('[NativeBlockingService] Event channel error: $e');
      },
    );
  }

  @override
  Stream<BlockedAppEvent> get onBlockedAppOpened => _eventController.stream;

  @override
  Future<void> startBlocking({
    required List<BlockedItem> itemsToBlock,
    required Duration duration,
    required bool isStrictMode,
  }) async {
    _currentBlockedPackages = itemsToBlock
        .where((item) => item.isApp && item.isEnabled)
        .map((item) => item.packageOrDomain)
        .toList();

    try {
      await _channel.invokeMethod('startBlocking', {
        'blockedPackages': _currentBlockedPackages,
        'isStrictMode': isStrictMode,
      });
    } catch (e) {
      // iOS path
      try {
        await _channel.invokeMethod('startBlocking', {
          'isStrictMode': isStrictMode,
        });
      } catch (_) {}
    }

    await setNotificationBlocking(enabled: true);
    _isActive = true;
  }

  @override
  Future<void> stopBlocking() async {
    try {
      await _channel.invokeMethod('stopBlocking');
    } catch (_) {}
    await setNotificationBlocking(enabled: false);
    _isActive = false;
    _currentBlockedPackages = [];
  }

  @override
  Future<bool> isBlockingActive() async {
    return _isActive;
  }

  @override
  Future<List<BlockedItem>> getInstalledApps() async {
    try {
      final result = await _channel.invokeMethod('getInstalledApps');
      if (result is List) {
        return result.asMap().entries.map((entry) {
          final map = entry.value as Map;
          final index = entry.key;
          return BlockedItem(
            id: (index + 1).toString(),
            name: map['appName'] as String? ?? 'Unknown',
            packageOrDomain: map['packageName'] as String? ?? map['bundleId'] as String? ?? '',
            isApp: true,
            isEnabled: true,
          );
        }).toList();
      }
    } catch (e) {
      debugPrint('[NativeBlockingService] Failed to get installed apps: $e');
    }
    return [];
  }

  @override
  Future<void> setNotificationBlocking({required bool enabled}) async {
    try {
      await _channel.invokeMethod('setNotificationBlocking', {
        'enabled': enabled,
        'blockedPackages': _currentBlockedPackages,
      });
    } catch (e) {
      debugPrint('[NativeBlockingService] Notification blocking failed: $e');
    }
  }

  @override
  Future<void> reportBypass(String packageOrDomain) async {
    try {
      await _channel.invokeMethod('reportBypass', {'package': packageOrDomain});
    } catch (e) {
      debugPrint('[NativeBlockingService] reportBypass failed: $e');
    }
  }

  @override
  Future<bool> hasUsageStatsPermission() async {
    try {
      return await _channel.invokeMethod('hasUsageStatsPermission');
    } catch (e) {
      return true; // non-Android fallback
    }
  }

  @override
  Future<bool> hasOverlayPermission() async {
    try {
      return await _channel.invokeMethod('hasOverlayPermission');
    } catch (e) {
      return true;
    }
  }

  @override
  Future<void> requestUsageStatsPermission() async {
    try {
      await _channel.invokeMethod('requestUsageStatsPermission');
    } catch (e) {
      debugPrint('[NativeBlockingService] requestUsageStatsPermission failed: $e');
    }
  }

  @override
  Future<void> requestOverlayPermission() async {
    try {
      await _channel.invokeMethod('requestOverlayPermission');
    } catch (e) {
      debugPrint('[NativeBlockingService] requestOverlayPermission failed: $e');
    }
  }

  @override
  Future<bool> isIgnoringBatteryOptimizations() async {
    try {
      return await _channel.invokeMethod('isIgnoringBatteryOptimizations');
    } catch (e) {
      return true;
    }
  }

  @override
  Future<void> requestBatteryOptimizationExemption() async {
    try {
      await _channel.invokeMethod('requestBatteryOptimizationExemption');
    } catch (e) {
      debugPrint('[NativeBlockingService] requestBatteryOptimizationExemption failed: $e');
    }
  }

  void dispose() {
    _nativeEventSub?.cancel();
    _eventController.close();
  }
}

class MockBlockingService implements BlockingService {
  bool _isActive = false;
  bool _notificationsBlocked = false;

  final _eventController = StreamController<BlockedAppEvent>.broadcast();
  Timer? _simulationTimer;

  bool get notificationsBlocked => _notificationsBlocked;

  @override
  Stream<BlockedAppEvent> get onBlockedAppOpened => _eventController.stream;

  @override
  Future<void> startBlocking({
    required List<BlockedItem> itemsToBlock,
    required Duration duration,
    required bool isStrictMode,
  }) async {
    _isActive = true;
    _notificationsBlocked = true;
    debugPrint(
      '[MockBlockingService] Started blocking ${itemsToBlock.length} items for ${duration.inMinutes}m (Strict: $isStrictMode)',
    );
  }

  @override
  Future<void> stopBlocking() async {
    _isActive = false;
    _notificationsBlocked = false;
    _simulationTimer?.cancel();
    debugPrint('[MockBlockingService] Stopped blocking.');
  }

  @override
  Future<bool> isBlockingActive() async {
    return _isActive;
  }

  /// Trigger a simulated blocked-app detection event (for testing on web)
  void simulateBlockedApp(String packageOrDomain, String appName) {
    if (!_isActive) return;
    _eventController.add(BlockedAppEvent(
      packageOrDomain: packageOrDomain,
      appName: appName,
      timestamp: DateTime.now(),
    ));
  }

  @override
  Future<void> reportBypass(String packageOrDomain) async {
    debugPrint('[MockBlockingService] PIN bypass reported for $packageOrDomain');
  }

  @override
  Future<List<BlockedItem>> getInstalledApps() async {
    return const [
      BlockedItem(id:'1', name:'Instagram',  packageOrDomain:'com.instagram.android',       isApp:true,  isEnabled:true,  category:'Social Media'),
      BlockedItem(id:'2', name:'YouTube',    packageOrDomain:'com.google.android.youtube',  isApp:true,  isEnabled:true,  category:'Entertainment'),
      BlockedItem(id:'3', name:'TikTok',     packageOrDomain:'com.zhiliaoapp.musically',    isApp:true,  isEnabled:true,  category:'Social Media'),
      BlockedItem(id:'4', name:'twitter.com',packageOrDomain:'twitter.com',                isApp:false, isEnabled:true,  category:'Websites'),
      BlockedItem(id:'5', name:'Reddit',     packageOrDomain:'com.reddit.frontpage',       isApp:true,  isEnabled:false, category:'News & Social'),
      BlockedItem(id:'6', name:'facebook.com',packageOrDomain:'facebook.com',              isApp:false, isEnabled:false, category:'Websites'),
    ];
  }

  @override
  Future<void> setNotificationBlocking({required bool enabled}) async {
    _notificationsBlocked = enabled;
    debugPrint('[MockBlockingService] Notification blocking: $enabled');
  }

  @override
  Future<bool> hasUsageStatsPermission() async => true;

  @override
  Future<bool> hasOverlayPermission() async => true;

  @override
  Future<void> requestUsageStatsPermission() async {}

  @override
  Future<void> requestOverlayPermission() async {}

  @override
  Future<bool> isIgnoringBatteryOptimizations() async => true;

  @override
  Future<void> requestBatteryOptimizationExemption() async {}

  void dispose() {
    _simulationTimer?.cancel();
    _eventController.close();
  }
}
