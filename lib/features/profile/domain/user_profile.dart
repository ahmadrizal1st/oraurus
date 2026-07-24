import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_profile.freezed.dart';
part 'user_profile.g.dart';

@freezed
class UserProfile with _$UserProfile {
  const factory UserProfile({
    required String id,
    required String name,
    @Default('1234') String pin,
    @Default(2450) int currentXp,
    @Default(7) int currentLevel,
    @Default('Baby Rex') String stageName,
    @Default(12) int currentStreak,
    @Default(18) int longestStreak,
    @Default(2915) int totalFocusMinutes, // 48h 35m
    @Default(true) bool notificationBlockingEnabled,
    @Default(true) bool strictModeDefault,
    @Default(false) bool isDarkMode,
    @Default(true) bool soundEnabled,
  }) = _UserProfile;

  factory UserProfile.fromJson(Map<String, dynamic> json) =>
      _$UserProfileFromJson(json);
}
