import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/session_stats.dart';
import '../../blocklist/data/blocklist_provider.dart';
import '../../profile/data/user_profile_provider.dart';

final statsProvider = Provider<SessionStats>((ref) {
  ref.watch(storageMutationProvider);
  final storage = ref.watch(storageServiceProvider);
  final profile = ref.watch(userProfileProvider);
  final logs = storage.getSessionLogs();
  final unlockedIds = storage.getUnlockedBadgeIds();

  final now = DateTime.now();

  // Weekly breakdown calculation (Mon to Sun)
  final mondayOfThisWeek = now.subtract(Duration(days: now.weekday - 1));
  final dayNames = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  final breakdown = List.generate(7, (index) {
    final targetDate = mondayOfThisWeek.add(Duration(days: index));
    final dayLogs = logs.where(
      (l) =>
          l.timestamp.year == targetDate.year &&
          l.timestamp.month == targetDate.month &&
          l.timestamp.day == targetDate.day &&
          l.isCompleted,
    );

    final totalMin = dayLogs.fold(0, (sum, l) => sum + l.durationMinutes);
    final isToday =
        targetDate.year == now.year &&
        targetDate.month == now.month &&
        targetDate.day == now.day;

    return DailyFocusStat(
      dayName: dayNames[index],
      focusMinutes: totalMin,
      isToday: isToday,
      hasCompletedSession: dayLogs.isNotEmpty,
    );
  });

  final weeklyTotalMin = breakdown.fold(0, (sum, d) => sum + d.focusMinutes);

  final todayLogs = logs.where(
    (l) =>
        l.timestamp.year == now.year &&
        l.timestamp.month == now.month &&
        l.timestamp.day == now.day &&
        l.isCompleted,
  );
  final todayFocusMinutes = todayLogs.fold(0, (sum, l) => sum + l.durationMinutes);
  final dailyGoalAchieved = todayFocusMinutes >= profile.dailyGoalMinutes;

  // Dynamic Badge Unlocking Engine
  final totalSessions = logs.where((l) => l.isCompleted).length;
  final strictModeMinutes = logs
      .where((l) => l.isCompleted && l.isStrictMode)
      .fold(0, (sum, l) => sum + l.durationMinutes);

  final List<AchievementBadge> allBadges = [
    AchievementBadge(
      id: '1',
      title: 'First Focus',
      description: 'Focus for 25 min',
      iconAsset: 'shield_clock',
      isUnlocked: unlockedIds.contains('1') || profile.totalFocusMinutes >= 25,
      currentProgress: profile.totalFocusMinutes.clamp(0, 25),
      targetProgress: 25,
      progressUnit: 'min',
    ),
    AchievementBadge(
      id: '2',
      title: 'Consistency King',
      description: '7 days streak',
      iconAsset: 'crown',
      isUnlocked: unlockedIds.contains('2') || profile.currentStreak >= 7,
      currentProgress: profile.currentStreak.clamp(0, 7),
      targetProgress: 7,
      progressUnit: 'days',
    ),
    AchievementBadge(
      id: '3',
      title: 'Unstoppable',
      description: '10 sessions',
      iconAsset: 'volcano',
      isUnlocked: unlockedIds.contains('3') || totalSessions >= 10,
      currentProgress: totalSessions.clamp(0, 10),
      targetProgress: 10,
      progressUnit: 'sessions',
    ),
    AchievementBadge(
      id: '4',
      title: 'Ora Peduli Pro',
      description: '5h in strict mode',
      iconAsset: 'dino_glasses',
      isUnlocked: unlockedIds.contains('4') || strictModeMinutes >= 300,
      currentProgress: strictModeMinutes.clamp(0, 300),
      targetProgress: 300,
      progressUnit: 'min',
    ),
    AchievementBadge(
      id: '5',
      title: 'Focus Master',
      description: '25h total focus',
      iconAsset: 'fireball',
      isUnlocked:
          unlockedIds.contains('5') || profile.totalFocusMinutes >= 1500,
      currentProgress: profile.totalFocusMinutes.clamp(0, 1500),
      targetProgress: 1500,
      progressUnit: 'min',
    ),
    AchievementBadge(
      id: '6',
      title: 'Pomodoro Master',
      description: '50 pomodoro sessions',
      iconAsset: 'timer',
      isUnlocked:
          unlockedIds.contains('6') || profile.pomodoroSessionsCompleted >= 50,
      currentProgress: profile.pomodoroSessionsCompleted.clamp(0, 50),
      targetProgress: 50,
      progressUnit: 'pomodoros',
    ),
    AchievementBadge(
      id: '7',
      title: 'Goal Crusher',
      description: '7 days hitting goal',
      iconAsset: 'target',
      isUnlocked:
          unlockedIds.contains('7') || profile.dailyGoalDays >= 7,
      currentProgress: profile.dailyGoalDays.clamp(0, 7),
      targetProgress: 7,
      progressUnit: 'days',
    ),
  ];

  return SessionStats(
    weeklyTotalMinutes: weeklyTotalMin,
    weeklyBreakdown: breakdown,
    badges: allBadges,
    streakDays: profile.currentStreak,
    longestStreakDays: profile.longestStreak,
    consistencyBreaks: profile.totalConsistencyBreaks,
    pomodoroSessionsCompleted: profile.pomodoroSessionsCompleted,
    dailyGoalMinutes: profile.dailyGoalMinutes,
    todayFocusMinutes: todayFocusMinutes,
    dailyGoalAchieved: dailyGoalAchieved,
  );
});
