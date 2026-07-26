// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'focus_session_log.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FocusSessionLogImpl _$$FocusSessionLogImplFromJson(
  Map<String, dynamic> json,
) => _$FocusSessionLogImpl(
  id: json['id'] as String,
  timestamp: DateTime.parse(json['timestamp'] as String),
  durationMinutes: (json['durationMinutes'] as num).toInt(),
  isStrictMode: json['isStrictMode'] as bool,
  xpEarned: (json['xpEarned'] as num).toInt(),
  isCompleted: json['isCompleted'] as bool? ?? true,
  isPomodoro: json['isPomodoro'] as bool? ?? false,
  pomodoroSessions: (json['pomodoroSessions'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$$FocusSessionLogImplToJson(
  _$FocusSessionLogImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'timestamp': instance.timestamp.toIso8601String(),
  'durationMinutes': instance.durationMinutes,
  'isStrictMode': instance.isStrictMode,
  'xpEarned': instance.xpEarned,
  'isCompleted': instance.isCompleted,
  'isPomodoro': instance.isPomodoro,
  'pomodoroSessions': instance.pomodoroSessions,
};
