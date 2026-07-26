import 'package:freezed_annotation/freezed_annotation.dart';

part 'pomodoro_config.freezed.dart';
part 'pomodoro_config.g.dart';

@freezed
class PomodoroConfig with _$PomodoroConfig {
  const factory PomodoroConfig({
    @Default(25) int focusMinutes,
    @Default(5) int shortBreakMinutes,
    @Default(15) int longBreakMinutes,
    @Default(4) int sessionsPerSet,
    @Default(true) bool autoStartBreaks,
    @Default(true) bool autoStartFocus,
  }) = _PomodoroConfig;

  factory PomodoroConfig.fromJson(Map<String, dynamic> json) =>
      _$PomodoroConfigFromJson(json);
}
