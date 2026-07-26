import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/user_profile.dart';
import '../../../core/services/storage_service.dart';
import '../../blocklist/data/blocklist_provider.dart';
import '../../../core/utils/dino_level_helper.dart';

final userProfileProvider =
    StateNotifierProvider<UserProfileNotifier, UserProfile>((ref) {
      final storage = ref.watch(storageServiceProvider);
      return UserProfileNotifier(ref, storage);
    });

class UserProfileNotifier extends StateNotifier<UserProfile> {
  final Ref _ref;
  final StorageService storage;

  UserProfileNotifier(this._ref, this.storage) : super(storage.getUserProfile());

  void _loadProfile() {
    state = storage.getUserProfile();
  }

  Future<void> addSessionResult({
    required int xpEarned,
    required int focusMinutes,
    required DateTime sessionTime,
    int consistencyBreaks = 0,
    int pomodoroSessions = 0,
  }) async {
    int newXp = state.currentXp + xpEarned;
    if (consistencyBreaks > 0) {
      newXp = (newXp - consistencyBreaks * 5).clamp(0, newXp);
    }
    final levelInfo = DinoLevelHelper.fromXp(newXp);
    final newLevel = levelInfo.level;
    final newStage = levelInfo.stageName;

    // Dynamic Streak Calculation — berbasis tanggal, bukan jumlah sesi
    String dateKey(DateTime d) =>
        '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

    final todayKey = dateKey(sessionTime);
    final lastKey = state.lastSessionDate;

    int newStreak;
    if (lastKey == todayKey) {
      // Sesi kedua+ di hari yang sama -> streak tidak berubah
      newStreak = state.currentStreak == 0 ? 1 : state.currentStreak;
    } else if (lastKey == null) {
      newStreak = 1;
    } else {
      final lastDate = DateTime.parse(lastKey);
      final diffDays =
          DateTime(sessionTime.year, sessionTime.month, sessionTime.day)
              .difference(DateTime(lastDate.year, lastDate.month, lastDate.day))
              .inDays;
      newStreak = diffDays == 1 ? state.currentStreak + 1 : 1;
    }

    int newLongest = newStreak > state.longestStreak
        ? newStreak
        : state.longestStreak;

    int newConsistencyBreaks = state.totalConsistencyBreaks + consistencyBreaks;

    if (consistencyBreaks > 0) {
      newStreak = 0;
    }

    // Daily goal tracking
    int newDailyGoalDays = state.dailyGoalDays;
    if (focusMinutes > 0) {
      final todayLogs = storage.getSessionLogs().where(
        (l) =>
            l.timestamp.year == sessionTime.year &&
            l.timestamp.month == sessionTime.month &&
            l.timestamp.day == sessionTime.day &&
            l.isCompleted,
      );
      final todayTotal = todayLogs.fold(0, (sum, l) => sum + l.durationMinutes) + focusMinutes;
      final goalLastDate = state.lastDailyGoalDate;
      if (todayTotal >= state.dailyGoalMinutes && goalLastDate != todayKey) {
        newDailyGoalDays = state.dailyGoalDays + 1;
      }
    }

    state = state.copyWith(
      currentXp: newXp,
      currentLevel: newLevel,
      stageName: newStage,
      currentStreak: newStreak,
      longestStreak: newLongest,
      totalFocusMinutes: state.totalFocusMinutes + focusMinutes,
      lastSessionDate: todayKey,
      totalConsistencyBreaks: newConsistencyBreaks,
      pomodoroSessionsCompleted: state.pomodoroSessionsCompleted + pomodoroSessions,
      dailyGoalDays: newDailyGoalDays,
      lastDailyGoalDate: newDailyGoalDays > state.dailyGoalDays ? todayKey : state.lastDailyGoalDate,
    );

    await storage.saveUserProfile(state);
  }

  Future<void> updatePin(String newPin) async {
    state = state.copyWith(pin: newPin);
    await storage.saveUserProfile(state);
  }

  Future<void> setDailyGoal(int minutes) async {
    state = state.copyWith(dailyGoalMinutes: minutes);
    await storage.saveUserProfile(state);
  }

  Future<void> toggleNotificationBlocking(bool enabled) async {
    state = state.copyWith(notificationBlockingEnabled: enabled);
    await storage.saveUserProfile(state);
  }

  Future<void> setCountdownStyle(String style) async {
    state = state.copyWith(countdownStyle: style);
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
      _ref.read(storageMutationProvider.notifier).state++;
    }
    return success;
  }

  String exportBackup() {
    return storage.exportBackupJson();
  }
}
