import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_profile.freezed.dart';
part 'user_profile.g.dart';

@freezed
class UserProfile with _$UserProfile {
  const factory UserProfile({
    required String id,
    @Default('RexFocus') String name,
    @Default('') String pin,
    @Default(0) int currentXp,
    @Default(1) int currentLevel,
    @Default('Dino Egg') String stageName,
    @Default(0) int currentStreak,
    @Default(0) int longestStreak,
    @Default(0) int totalFocusMinutes,
    String? lastSessionDate,
    @Default(true) bool notificationBlockingEnabled,
    @Default(true) bool strictModeDefault,
    @Default(false) bool isDarkMode,
    @Default(true) bool soundEnabled,
    @Default(0) int totalConsistencyBreaks,
    @Default(0) int pomodoroSessionsCompleted,
    @Default(60) int dailyGoalMinutes,
    @Default(0) int dailyGoalDays,
    String? lastDailyGoalDate,
    @Default('classic') String countdownStyle,
  }) = _UserProfile;

  factory UserProfile.fromJson(Map<String, dynamic> json) =>
      _$UserProfileFromJson(json);
}
