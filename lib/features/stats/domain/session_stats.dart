import 'package:freezed_annotation/freezed_annotation.dart';

part 'session_stats.freezed.dart';
part 'session_stats.g.dart';

@freezed
class AchievementBadge with _$AchievementBadge {
  const factory AchievementBadge({
    required String id,
    required String title,
    required String description,
    required String iconAsset,
    @Default(true) bool isUnlocked,
    DateTime? unlockedAt,
  }) = _AchievementBadge;

  factory AchievementBadge.fromJson(Map<String, dynamic> json) =>
      _$AchievementBadgeFromJson(json);
}

@freezed
class DailyFocusStat with _$DailyFocusStat {
  const factory DailyFocusStat({
    required String dayName, // Mon, Tue, etc.
    required int focusMinutes,
    @Default(false) bool isToday,
    @Default(true) bool hasCompletedSession,
  }) = _DailyFocusStat;

  factory DailyFocusStat.fromJson(Map<String, dynamic> json) =>
      _$DailyFocusStatFromJson(json);
}

@freezed
class SessionStats with _$SessionStats {
  const factory SessionStats({
    required int weeklyTotalMinutes,
    required List<DailyFocusStat> weeklyBreakdown,
    required List<AchievementBadge> badges,
    @Default(12) int streakDays,
    @Default(18) int longestStreakDays,
  }) = _SessionStats;

  factory SessionStats.fromJson(Map<String, dynamic> json) =>
      _$SessionStatsFromJson(json);
}
