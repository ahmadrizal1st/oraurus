// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'focus_session.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FocusSessionImpl _$$FocusSessionImplFromJson(Map<String, dynamic> json) =>
    _$FocusSessionImpl(
      id: json['id'] as String,
      targetDurationSeconds: (json['targetDurationSeconds'] as num).toInt(),
      elapsedSeconds: (json['elapsedSeconds'] as num).toInt(),
      status:
          $enumDecodeNullable(_$SessionStatusEnumMap, json['status']) ??
          SessionStatus.idle,
      isStrictMode: json['isStrictMode'] as bool? ?? true,
      xpEarned: (json['xpEarned'] as num?)?.toInt() ?? 0,
      startTime: json['startTime'] == null
          ? null
          : DateTime.parse(json['startTime'] as String),
      endTime: json['endTime'] == null
          ? null
          : DateTime.parse(json['endTime'] as String),
      category: json['category'] as String?,
    );

Map<String, dynamic> _$$FocusSessionImplToJson(_$FocusSessionImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'targetDurationSeconds': instance.targetDurationSeconds,
      'elapsedSeconds': instance.elapsedSeconds,
      'status': _$SessionStatusEnumMap[instance.status]!,
      'isStrictMode': instance.isStrictMode,
      'xpEarned': instance.xpEarned,
      'startTime': instance.startTime?.toIso8601String(),
      'endTime': instance.endTime?.toIso8601String(),
      'category': instance.category,
    };

const _$SessionStatusEnumMap = {
  SessionStatus.idle: 'idle',
  SessionStatus.running: 'running',
  SessionStatus.paused: 'paused',
  SessionStatus.completed: 'completed',
  SessionStatus.cancelled: 'cancelled',
};
