// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserProfileImpl _$$UserProfileImplFromJson(Map<String, dynamic> json) =>
    _$UserProfileImpl(
      id: json['id'] as String,
      name: json['name'] as String? ?? 'RexFocus',
      pin: json['pin'] as String? ?? '',
      currentXp: (json['currentXp'] as num?)?.toInt() ?? 0,
      currentLevel: (json['currentLevel'] as num?)?.toInt() ?? 1,
      stageName: json['stageName'] as String? ?? 'Dino Egg',
      currentStreak: (json['currentStreak'] as num?)?.toInt() ?? 0,
      longestStreak: (json['longestStreak'] as num?)?.toInt() ?? 0,
      totalFocusMinutes: (json['totalFocusMinutes'] as num?)?.toInt() ?? 0,
      lastSessionDate: json['lastSessionDate'] as String?,
      notificationBlockingEnabled:
          json['notificationBlockingEnabled'] as bool? ?? true,
      strictModeDefault: json['strictModeDefault'] as bool? ?? true,
      isDarkMode: json['isDarkMode'] as bool? ?? false,
      soundEnabled: json['soundEnabled'] as bool? ?? true,
      totalConsistencyBreaks:
          (json['totalConsistencyBreaks'] as num?)?.toInt() ?? 0,
      pomodoroSessionsCompleted:
          (json['pomodoroSessionsCompleted'] as num?)?.toInt() ?? 0,
      dailyGoalMinutes: (json['dailyGoalMinutes'] as num?)?.toInt() ?? 60,
      dailyGoalDays: (json['dailyGoalDays'] as num?)?.toInt() ?? 0,
      lastDailyGoalDate: json['lastDailyGoalDate'] as String?,
      countdownStyle: json['countdownStyle'] as String? ?? 'classic',
    );

Map<String, dynamic> _$$UserProfileImplToJson(_$UserProfileImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'pin': instance.pin,
      'currentXp': instance.currentXp,
      'currentLevel': instance.currentLevel,
      'stageName': instance.stageName,
      'currentStreak': instance.currentStreak,
      'longestStreak': instance.longestStreak,
      'totalFocusMinutes': instance.totalFocusMinutes,
      'lastSessionDate': instance.lastSessionDate,
      'notificationBlockingEnabled': instance.notificationBlockingEnabled,
      'strictModeDefault': instance.strictModeDefault,
      'isDarkMode': instance.isDarkMode,
      'soundEnabled': instance.soundEnabled,
      'totalConsistencyBreaks': instance.totalConsistencyBreaks,
      'pomodoroSessionsCompleted': instance.pomodoroSessionsCompleted,
      'dailyGoalMinutes': instance.dailyGoalMinutes,
      'dailyGoalDays': instance.dailyGoalDays,
      'lastDailyGoalDate': instance.lastDailyGoalDate,
      'countdownStyle': instance.countdownStyle,
    };
