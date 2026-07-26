// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pomodoro_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PomodoroConfigImpl _$$PomodoroConfigImplFromJson(Map<String, dynamic> json) =>
    _$PomodoroConfigImpl(
      focusMinutes: (json['focusMinutes'] as num?)?.toInt() ?? 25,
      shortBreakMinutes: (json['shortBreakMinutes'] as num?)?.toInt() ?? 5,
      longBreakMinutes: (json['longBreakMinutes'] as num?)?.toInt() ?? 15,
      sessionsPerSet: (json['sessionsPerSet'] as num?)?.toInt() ?? 4,
      autoStartBreaks: json['autoStartBreaks'] as bool? ?? true,
      autoStartFocus: json['autoStartFocus'] as bool? ?? true,
    );

Map<String, dynamic> _$$PomodoroConfigImplToJson(
  _$PomodoroConfigImpl instance,
) => <String, dynamic>{
  'focusMinutes': instance.focusMinutes,
  'shortBreakMinutes': instance.shortBreakMinutes,
  'longBreakMinutes': instance.longBreakMinutes,
  'sessionsPerSet': instance.sessionsPerSet,
  'autoStartBreaks': instance.autoStartBreaks,
  'autoStartFocus': instance.autoStartFocus,
};
