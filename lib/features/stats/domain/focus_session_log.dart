import 'package:freezed_annotation/freezed_annotation.dart';

part 'focus_session_log.freezed.dart';
part 'focus_session_log.g.dart';

@freezed
class FocusSessionLog with _$FocusSessionLog {
  const factory FocusSessionLog({
    required String id,
    required DateTime timestamp,
    required int durationMinutes,
    required bool isStrictMode,
    required int xpEarned,
    @Default(true) bool isCompleted,
    @Default(false) bool isPomodoro,
    @Default(0) int pomodoroSessions,
  }) = _FocusSessionLog;

  factory FocusSessionLog.fromJson(Map<String, dynamic> json) =>
      _$FocusSessionLogFromJson(json);
}
