// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_stats.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AchievementBadgeImpl _$$AchievementBadgeImplFromJson(
  Map<String, dynamic> json,
) => _$AchievementBadgeImpl(
  id: json['id'] as String,
  title: json['title'] as String,
  description: json['description'] as String,
  iconAsset: json['iconAsset'] as String,
  isUnlocked: json['isUnlocked'] as bool? ?? false,
  unlockedAt: json['unlockedAt'] == null
      ? null
      : DateTime.parse(json['unlockedAt'] as String),
  currentProgress: (json['currentProgress'] as num?)?.toInt() ?? 0,
  targetProgress: (json['targetProgress'] as num?)?.toInt() ?? 1,
  progressUnit: json['progressUnit'] as String? ?? '',
);

Map<String, dynamic> _$$AchievementBadgeImplToJson(
  _$AchievementBadgeImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'description': instance.description,
  'iconAsset': instance.iconAsset,
  'isUnlocked': instance.isUnlocked,
  'unlockedAt': instance.unlockedAt?.toIso8601String(),
  'currentProgress': instance.currentProgress,
  'targetProgress': instance.targetProgress,
  'progressUnit': instance.progressUnit,
};

_$DailyFocusStatImpl _$$DailyFocusStatImplFromJson(Map<String, dynamic> json) =>
    _$DailyFocusStatImpl(
      dayName: json['dayName'] as String,
      focusMinutes: (json['focusMinutes'] as num).toInt(),
      isToday: json['isToday'] as bool? ?? false,
      hasCompletedSession: json['hasCompletedSession'] as bool? ?? true,
    );

Map<String, dynamic> _$$DailyFocusStatImplToJson(
  _$DailyFocusStatImpl instance,
) => <String, dynamic>{
  'dayName': instance.dayName,
  'focusMinutes': instance.focusMinutes,
  'isToday': instance.isToday,
  'hasCompletedSession': instance.hasCompletedSession,
};

_$SessionStatsImpl _$$SessionStatsImplFromJson(Map<String, dynamic> json) =>
    _$SessionStatsImpl(
      weeklyTotalMinutes: (json['weeklyTotalMinutes'] as num).toInt(),
      weeklyBreakdown: (json['weeklyBreakdown'] as List<dynamic>)
          .map((e) => DailyFocusStat.fromJson(e as Map<String, dynamic>))
          .toList(),
      badges: (json['badges'] as List<dynamic>)
          .map((e) => AchievementBadge.fromJson(e as Map<String, dynamic>))
          .toList(),
      streakDays: (json['streakDays'] as num?)?.toInt() ?? 0,
      longestStreakDays: (json['longestStreakDays'] as num?)?.toInt() ?? 0,
      consistencyBreaks: (json['consistencyBreaks'] as num?)?.toInt() ?? 0,
      pomodoroSessionsCompleted:
          (json['pomodoroSessionsCompleted'] as num?)?.toInt() ?? 0,
      dailyGoalMinutes: (json['dailyGoalMinutes'] as num?)?.toInt() ?? 60,
      todayFocusMinutes: (json['todayFocusMinutes'] as num?)?.toInt() ?? 0,
      dailyGoalAchieved: json['dailyGoalAchieved'] as bool? ?? false,
    );

Map<String, dynamic> _$$SessionStatsImplToJson(_$SessionStatsImpl instance) =>
    <String, dynamic>{
      'weeklyTotalMinutes': instance.weeklyTotalMinutes,
      'weeklyBreakdown': instance.weeklyBreakdown,
      'badges': instance.badges,
      'streakDays': instance.streakDays,
      'longestStreakDays': instance.longestStreakDays,
      'consistencyBreaks': instance.consistencyBreaks,
      'pomodoroSessionsCompleted': instance.pomodoroSessionsCompleted,
      'dailyGoalMinutes': instance.dailyGoalMinutes,
      'todayFocusMinutes': instance.todayFocusMinutes,
      'dailyGoalAchieved': instance.dailyGoalAchieved,
    };
