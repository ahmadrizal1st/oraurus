import 'package:freezed_annotation/freezed_annotation.dart';

part 'focus_session.freezed.dart';
part 'focus_session.g.dart';

enum SessionStatus { idle, running, paused, completed, cancelled }

@freezed
class FocusSession with _$FocusSession {
  const factory FocusSession({
    required String id,
    required int targetDurationSeconds,
    required int elapsedSeconds,
    @Default(SessionStatus.idle) SessionStatus status,
    @Default(true) bool isStrictMode,
    @Default(0) int xpEarned,
    DateTime? startTime,
    DateTime? endTime,
    String? category,
  }) = _FocusSession;

  factory FocusSession.fromJson(Map<String, dynamic> json) =>
      _$FocusSessionFromJson(json);
}
