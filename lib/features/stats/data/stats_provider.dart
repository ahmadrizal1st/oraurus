import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/session_stats.dart';
import '../../blocklist/data/blocklist_provider.dart';
import '../../profile/data/user_profile_provider.dart';

final statsProvider = Provider<SessionStats>((ref) {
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
    ),
    AchievementBadge(
      id: '2',
      title: 'Consistency King',
      description: '7 days streak',
      iconAsset: 'crown',
      isUnlocked: unlockedIds.contains('2') || profile.currentStreak >= 7,
    ),
    AchievementBadge(
      id: '3',
      title: 'Unstoppable',
      description: '10 sessions',
      iconAsset: 'volcano',
      isUnlocked: unlockedIds.contains('3') || totalSessions >= 10,
    ),
    AchievementBadge(
      id: '4',
      title: 'Ora Peduli Pro',
      description: '5h in strict mode',
      iconAsset: 'dino_glasses',
      isUnlocked: unlockedIds.contains('4') || strictModeMinutes >= 300,
    ),
    AchievementBadge(
      id: '5',
      title: 'Focus Master',
      description: '25h total focus',
      iconAsset: 'fireball',
      isUnlocked:
          unlockedIds.contains('5') || profile.totalFocusMinutes >= 1500,
    ),
  ];

  return SessionStats(
    weeklyTotalMinutes: weeklyTotalMin,
    weeklyBreakdown: breakdown,
    badges: allBadges,
    streakDays: profile.currentStreak,
    longestStreakDays: profile.longestStreak,
  );
});
