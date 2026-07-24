import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/user_profile.dart';
import '../../../core/services/storage_service.dart';
import '../../blocklist/data/blocklist_provider.dart';

final userProfileProvider =
    StateNotifierProvider<UserProfileNotifier, UserProfile>((ref) {
      final storage = ref.watch(storageServiceProvider);
      return UserProfileNotifier(storage);
    });

class UserProfileNotifier extends StateNotifier<UserProfile> {
  final StorageService storage;

  UserProfileNotifier(this.storage)
    : super(
        const UserProfile(
          id: 'user_1',
          name: 'RexFocus',
          currentXp: 0,
          currentLevel: 1,
          stageName: 'Dino Egg',
          currentStreak: 0,
          longestStreak: 0,
          totalFocusMinutes: 0,
        ),
      ) {
    _loadProfile();
  }

  void _loadProfile() {
    state = storage.getUserProfile();
  }

  Future<void> addSessionResult({
    required int xpEarned,
    required int focusMinutes,
    required DateTime sessionTime,
  }) async {
    int newXp = state.currentXp + xpEarned;
    int newLevel = 1;
    String newStage = 'Dino Egg';

    // Dynamic Dino Level Mapping based on Real XP
    if (newXp >= 3000) {
      newLevel = 20;
      newStage = 'Alpha Rex';
    } else if (newXp >= 2000) {
      newLevel = 12;
      newStage = 'Teen Rex';
    } else if (newXp >= 1000) {
      newLevel = 7;
      newStage = 'Baby Rex';
    } else if (newXp >= 300) {
      newLevel = 2;
      newStage = 'Hatchling';
    }

    // Dynamic Streak Calculation
    int newStreak = state.currentStreak + 1;
    int newLongest = newStreak > state.longestStreak
        ? newStreak
        : state.longestStreak;

    state = state.copyWith(
      currentXp: newXp,
      currentLevel: newLevel,
      stageName: newStage,
      currentStreak: newStreak,
      longestStreak: newLongest,
      totalFocusMinutes: state.totalFocusMinutes + focusMinutes,
    );

    await storage.saveUserProfile(state);
  }

  Future<void> updatePin(String newPin) async {
    state = state.copyWith(pin: newPin);
    await storage.saveUserProfile(state);
  }

  Future<void> toggleNotificationBlocking(bool enabled) async {
    state = state.copyWith(notificationBlockingEnabled: enabled);
    await storage.saveUserProfile(state);
  }

  Future<void> toggleDarkMode(bool enabled) async {
    state = state.copyWith(isDarkMode: enabled);
    await storage.saveUserProfile(state);
  }

  Future<void> toggleSound(bool enabled) async {
    state = state.copyWith(soundEnabled: enabled);
    await storage.saveUserProfile(state);
  }

  Future<bool> importBackup(String jsonString) async {
    final success = await storage.importBackupJson(jsonString);
    if (success) {
      _loadProfile();
    }
    return success;
  }

  String exportBackup() {
    return storage.exportBackupJson();
  }
}
