// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserProfileImpl _$$UserProfileImplFromJson(Map<String, dynamic> json) =>
    _$UserProfileImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      pin: json['pin'] as String? ?? '1234',
      currentXp: (json['currentXp'] as num?)?.toInt() ?? 2450,
      currentLevel: (json['currentLevel'] as num?)?.toInt() ?? 7,
      stageName: json['stageName'] as String? ?? 'Baby Rex',
      currentStreak: (json['currentStreak'] as num?)?.toInt() ?? 12,
      longestStreak: (json['longestStreak'] as num?)?.toInt() ?? 18,
      totalFocusMinutes: (json['totalFocusMinutes'] as num?)?.toInt() ?? 2915,
      notificationBlockingEnabled:
          json['notificationBlockingEnabled'] as bool? ?? true,
      strictModeDefault: json['strictModeDefault'] as bool? ?? true,
      isDarkMode: json['isDarkMode'] as bool? ?? false,
      soundEnabled: json['soundEnabled'] as bool? ?? true,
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
      'notificationBlockingEnabled': instance.notificationBlockingEnabled,
      'strictModeDefault': instance.strictModeDefault,
      'isDarkMode': instance.isDarkMode,
      'soundEnabled': instance.soundEnabled,
    };
