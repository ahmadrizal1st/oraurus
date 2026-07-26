import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../features/blocklist/domain/blocked_item.dart';
import '../../features/profile/domain/user_profile.dart';
import '../../features/stats/domain/focus_session_log.dart';
import '../../features/focus_session/domain/focus_session.dart';
import '../../features/focus_session/domain/pomodoro_config.dart';

class StorageService {
  static const String _keyBlockedItems = 'oraurus_blocked_items';
  static const String _keyUserProfile = 'oraurus_user_profile';
  static const String _keySessionLogs = 'oraurus_session_logs';
  static const String _keyUnlockedBadges = 'oraurus_unlocked_badges';
  static const String _keyCurrentSession = 'oraurus_current_session';
  static const String _keyPomodoroConfig = 'oraurus_pomodoro_config';
  static const String _keySelectedSound = 'oraurus_selected_sound';
  static const String _keySoundVolume = 'oraurus_sound_volume';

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
      return [];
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
      debugPrint('Error parsing user profile, resetting to fresh state: $e');
      return const UserProfile(
        id: 'user_1',
        name: 'RexFocus',
        currentXp: 0,
        currentLevel: 1,
        stageName: 'Dino Egg',
        currentStreak: 0,
        longestStreak: 0,
        totalFocusMinutes: 0,
        lastSessionDate: null,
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

  // --- Current Session Persistence ---
  FocusSession? getCurrentSession() {
    final raw = _prefs.getString(_keyCurrentSession);
    if (raw == null) return null;
    try {
      return FocusSession.fromJson(jsonDecode(raw));
    } catch (e) {
      debugPrint('Error parsing current session: $e');
      return null;
    }
  }

  Future<void> saveCurrentSession(FocusSession session) async {
    await _prefs.setString(
      _keyCurrentSession,
      jsonEncode(session.toJson()),
    );
  }

  Future<void> clearCurrentSession() async {
    await _prefs.remove(_keyCurrentSession);
  }

  // --- Pomodoro Config ---
  PomodoroConfig getPomodoroConfig() {
    final raw = _prefs.getString(_keyPomodoroConfig);
    if (raw == null) return const PomodoroConfig();
    try {
      return PomodoroConfig.fromJson(jsonDecode(raw));
    } catch (e) {
      debugPrint('Error parsing pomodoro config: $e');
      return const PomodoroConfig();
    }
  }

  Future<void> savePomodoroConfig(PomodoroConfig config) async {
    await _prefs.setString(
      _keyPomodoroConfig,
      jsonEncode(config.toJson()),
    );
  }

  // --- Soundscape ---
  String getSelectedSound() {
    return _prefs.getString(_keySelectedSound) ?? 'none';
  }

  Future<void> saveSelectedSound(String sound) async {
    await _prefs.setString(_keySelectedSound, sound);
  }

  double getSoundVolume() {
    return _prefs.getDouble(_keySoundVolume) ?? 0.5;
  }

  Future<void> saveSoundVolume(double volume) async {
    await _prefs.setDouble(_keySoundVolume, volume);
  }

  // --- Reset All Data ---
  Future<void> clearAll() async {
    await _prefs.remove(_keyBlockedItems);
    await _prefs.remove(_keyUserProfile);
    await _prefs.remove(_keySessionLogs);
    await _prefs.remove(_keyUnlockedBadges);
    await _prefs.remove(_keyCurrentSession);
    await _prefs.remove(_keyPomodoroConfig);
    await _prefs.remove(_keySelectedSound);
    await _prefs.remove(_keySoundVolume);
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
      'pomodoro_config': getPomodoroConfig().toJson(),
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
      if (data.containsKey('pomodoro_config')) {
        final config = PomodoroConfig.fromJson(data['pomodoro_config']);
        await savePomodoroConfig(config);
      }
      return true;
    } catch (e) {
      debugPrint('Failed to import backup: $e');
      return false;
    }
  }
}
