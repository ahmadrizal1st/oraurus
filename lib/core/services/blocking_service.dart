import 'package:flutter/foundation.dart';
import '../../features/blocklist/domain/blocked_item.dart';

/// Abstract service isolating native Screen Time (iOS) & UsageStatsManager/Overlay (Android)
/// platform channel calls behind a clean Dart interface.
abstract class BlockingService {
  /// Start enforcing app & website blocking for active focus session
  Future<void> startBlocking({
    required List<BlockedItem> itemsToBlock,
    required Duration duration,
    required bool isStrictMode,
  });

  /// Stop blocking and remove shields/overlays
  Future<void> stopBlocking();

  /// Check if blocking service is actively shielding
  Future<bool> isBlockingActive();

  /// Retrieve list of installed apps on device for block list selection
  Future<List<BlockedItem>> getInstalledApps();

  /// Suppress or restore notifications during session
  Future<void> setNotificationBlocking({required bool enabled});
}

/// Mock implementation of [BlockingService] for offline UI development and stubs.
class MockBlockingService implements BlockingService {
  bool _isActive = false;
  bool _notificationsBlocked = false;

  bool get notificationsBlocked => _notificationsBlocked;

  @override
  Future<void> startBlocking({
    required List<BlockedItem> itemsToBlock,
    required Duration duration,
    required bool isStrictMode,
  }) async {
    _isActive = true;
    debugPrint(
      '[MockBlockingService] Started blocking ${itemsToBlock.length} items for ${duration.inMinutes}m (Strict: $isStrictMode)',
    );
  }

  @override
  Future<void> stopBlocking() async {
    _isActive = false;
    debugPrint('[MockBlockingService] Stopped blocking.');
  }

  @override
  Future<bool> isBlockingActive() async {
    return _isActive;
  }

  @override
  Future<List<BlockedItem>> getInstalledApps() async {
    return const [
      BlockedItem(
        id: '1',
        name: 'Instagram',
        packageOrDomain: 'com.instagram.android',
        isApp: true,
        isEnabled: true,
        category: 'Social Media',
      ),
      BlockedItem(
        id: '2',
        name: 'YouTube',
        packageOrDomain: 'com.google.android.youtube',
        isApp: true,
        isEnabled: true,
        category: 'Entertainment',
      ),
      BlockedItem(
        id: '3',
        name: 'TikTok',
        packageOrDomain: 'com.zhiliaoapp.musically',
        isApp: true,
        isEnabled: true,
        category: 'Social Media',
      ),
      BlockedItem(
        id: '4',
        name: 'twitter.com',
        packageOrDomain: 'twitter.com',
        isApp: false,
        isEnabled: true,
        category: 'Websites',
      ),
      BlockedItem(
        id: '5',
        name: 'Reddit',
        packageOrDomain: 'com.reddit.frontpage',
        isApp: true,
        isEnabled: false,
        category: 'News & Social',
      ),
      BlockedItem(
        id: '6',
        name: 'facebook.com',
        packageOrDomain: 'facebook.com',
        isApp: false,
        isEnabled: false,
        category: 'Websites',
      ),
    ];
  }

  @override
  Future<void> setNotificationBlocking({required bool enabled}) async {
    _notificationsBlocked = enabled;
    debugPrint('[MockBlockingService] Notification blocking: $enabled');
  }
}
