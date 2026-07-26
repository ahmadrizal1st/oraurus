import 'package:freezed_annotation/freezed_annotation.dart';

part 'focus_session.freezed.dart';
part 'focus_session.g.dart';

enum SessionStatus { idle, running, paused, completed, cancelled }

enum PomodoroPhase { focus, shortBreak, longBreak }

enum CountdownStyle { classic, flip, digital, minimal }

@freezed
class FocusSession with _$FocusSession {
  const factory FocusSession({
    required String id,
    required int targetDurationSeconds,
    required int elapsedSeconds,
    @Default(SessionStatus.idle) SessionStatus status,
    @Default(true) bool isStrictMode,
    @Default(0) int xpEarned,
    @Default(0) int consistencyBreaks,
    DateTime? startTime,
    DateTime? endTime,
    String? category,
    @Default(false) bool pomodoroMode,
    @Default(PomodoroPhase.focus) PomodoroPhase pomodoroPhase,
    @Default(0) int pomodoroCycle,
    @Default(0) int pomodoroBreakCycle,
  }) = _FocusSession;

  factory FocusSession.fromJson(Map<String, dynamic> json) =>
      _$FocusSessionFromJson(json);
}
