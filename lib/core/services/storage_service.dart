import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../features/blocklist/domain/blocked_item.dart';
import '../../features/profile/domain/user_profile.dart';
import '../../features/stats/domain/focus_session_log.dart';

class StorageService {
  static const String _keyBlockedItems = 'oraurus_blocked_items';
  static const String _keyUserProfile = 'oraurus_user_profile';
  static const String _keySessionLogs = 'oraurus_session_logs';
  static const String _keyUnlockedBadges = 'oraurus_unlocked_badges';

  final SharedPreferences _prefs;

  StorageService(this._prefs);

  static Future<StorageService> init() async {
    final prefs = await SharedPreferences.getInstance();
    return StorageService(prefs);
  }

  // --- Blocked Items ---
  List<BlockedItem> getBlockedItems() {
    final raw = _prefs.getString(_keyBlockedItems);
    if (raw == null) {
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
      ];
    }
    try {
      final List list = jsonDecode(raw);
      return list.map((item) => BlockedItem.fromJson(item)).toList();
    } catch (e) {
      debugPrint('Error parsing blocked items: $e');
      return [];
    }
  }

  Future<void> saveBlockedItems(List<BlockedItem> items) async {
    final jsonString = jsonEncode(items.map((i) => i.toJson()).toList());
    await _prefs.setString(_keyBlockedItems, jsonString);
  }

  // --- User Profile & XP ---
  UserProfile getUserProfile() {
    final raw = _prefs.getString(_keyUserProfile);
    if (raw == null) {
      // Clean initial user profile state for new user
      return const UserProfile(
        id: 'user_1',
        name: 'RexFocus',
        pin: '1234',
        currentXp: 0,
        currentLevel: 1,
        stageName: 'Dino Egg',
        currentStreak: 0,
        longestStreak: 0,
        totalFocusMinutes: 0,
      );
    }
    try {
      return UserProfile.fromJson(jsonDecode(raw));
    } catch (e) {
      return const UserProfile(
        id: 'user_1',
        name: 'RexFocus',
        pin: '1234',
        currentXp: 0,
        currentLevel: 1,
        stageName: 'Dino Egg',
      );
    }
  }

  Future<void> saveUserProfile(UserProfile profile) async {
    await _prefs.setString(_keyUserProfile, jsonEncode(profile.toJson()));
  }

  // --- Focus Session Logs ---
  List<FocusSessionLog> getSessionLogs() {
    final raw = _prefs.getString(_keySessionLogs);
    if (raw == null) return [];
    try {
      final List list = jsonDecode(raw);
      return list.map((item) => FocusSessionLog.fromJson(item)).toList();
    } catch (e) {
      debugPrint('Error parsing session logs: $e');
      return [];
    }
  }

  Future<void> addSessionLog(FocusSessionLog log) async {
    final logs = getSessionLogs();
    logs.add(log);
    final jsonString = jsonEncode(logs.map((l) => l.toJson()).toList());
    await _prefs.setString(_keySessionLogs, jsonString);
  }

  // --- Unlocked Badges ---
  Set<String> getUnlockedBadgeIds() {
    final raw = _prefs.getStringList(_keyUnlockedBadges);
    return raw?.toSet() ?? {};
  }

  Future<void> saveUnlockedBadgeIds(Set<String> badgeIds) async {
    await _prefs.setStringList(_keyUnlockedBadges, badgeIds.toList());
  }

  // --- Export & Import Offline Backup JSON ---
  String exportBackupJson() {
    final data = {
      'app': 'Oraurus',
      'version': '1.0.0',
      'exported_at': DateTime.now().toIso8601String(),
      'profile': getUserProfile().toJson(),
      'blocked_items': getBlockedItems().map((i) => i.toJson()).toList(),
      'session_logs': getSessionLogs().map((l) => l.toJson()).toList(),
      'unlocked_badges': getUnlockedBadgeIds().toList(),
    };
    return const JsonEncoder.withIndent('  ').convert(data);
  }

  Future<bool> importBackupJson(String jsonString) async {
    try {
      final Map<String, dynamic> data = jsonDecode(jsonString);
      if (data['app'] != 'Oraurus' || !data.containsKey('profile')) {
        return false;
      }
      if (data.containsKey('profile')) {
        final profile = UserProfile.fromJson(data['profile']);
        await saveUserProfile(profile);
      }
      if (data.containsKey('blocked_items')) {
        final List itemsJson = data['blocked_items'];
        final items = itemsJson.map((i) => BlockedItem.fromJson(i)).toList();
        await saveBlockedItems(items);
      }
      if (data.containsKey('session_logs')) {
        final List logsJson = data['session_logs'];
        final logs = logsJson.map((l) => FocusSessionLog.fromJson(l)).toList();
        await _prefs.setString(
          _keySessionLogs,
          jsonEncode(logs.map((l) => l.toJson()).toList()),
        );
      }
      if (data.containsKey('unlocked_badges')) {
        final List badges = data['unlocked_badges'];
        await saveUnlockedBadgeIds(badges.map((b) => b.toString()).toSet());
      }
      return true;
    } catch (e) {
      debugPrint('Failed to import backup: $e');
      return false;
    }
  }
}
