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
      consistencyBreaks: (json['consistencyBreaks'] as num?)?.toInt() ?? 0,
      startTime: json['startTime'] == null
          ? null
          : DateTime.parse(json['startTime'] as String),
      endTime: json['endTime'] == null
          ? null
          : DateTime.parse(json['endTime'] as String),
      category: json['category'] as String?,
      pomodoroMode: json['pomodoroMode'] as bool? ?? false,
      pomodoroPhase:
          $enumDecodeNullable(_$PomodoroPhaseEnumMap, json['pomodoroPhase']) ??
          PomodoroPhase.focus,
      pomodoroCycle: (json['pomodoroCycle'] as num?)?.toInt() ?? 0,
      pomodoroBreakCycle: (json['pomodoroBreakCycle'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$FocusSessionImplToJson(_$FocusSessionImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'targetDurationSeconds': instance.targetDurationSeconds,
      'elapsedSeconds': instance.elapsedSeconds,
      'status': _$SessionStatusEnumMap[instance.status]!,
      'isStrictMode': instance.isStrictMode,
      'xpEarned': instance.xpEarned,
      'consistencyBreaks': instance.consistencyBreaks,
      'startTime': instance.startTime?.toIso8601String(),
      'endTime': instance.endTime?.toIso8601String(),
      'category': instance.category,
      'pomodoroMode': instance.pomodoroMode,
      'pomodoroPhase': _$PomodoroPhaseEnumMap[instance.pomodoroPhase]!,
      'pomodoroCycle': instance.pomodoroCycle,
      'pomodoroBreakCycle': instance.pomodoroBreakCycle,
    };

const _$SessionStatusEnumMap = {
  SessionStatus.idle: 'idle',
  SessionStatus.running: 'running',
  SessionStatus.paused: 'paused',
  SessionStatus.completed: 'completed',
  SessionStatus.cancelled: 'cancelled',
};

const _$PomodoroPhaseEnumMap = {
  PomodoroPhase.focus: 'focus',
  PomodoroPhase.shortBreak: 'shortBreak',
  PomodoroPhase.longBreak: 'longBreak',
};
