// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'focus_session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

FocusSession _$FocusSessionFromJson(Map<String, dynamic> json) {
  return _FocusSession.fromJson(json);
}

/// @nodoc
mixin _$FocusSession {
  String get id => throw _privateConstructorUsedError;
  int get targetDurationSeconds => throw _privateConstructorUsedError;
  int get elapsedSeconds => throw _privateConstructorUsedError;
  SessionStatus get status => throw _privateConstructorUsedError;
  bool get isStrictMode => throw _privateConstructorUsedError;
  int get xpEarned => throw _privateConstructorUsedError;
  int get consistencyBreaks => throw _privateConstructorUsedError;
  DateTime? get startTime => throw _privateConstructorUsedError;
  DateTime? get endTime => throw _privateConstructorUsedError;
  String? get category => throw _privateConstructorUsedError;
  bool get pomodoroMode => throw _privateConstructorUsedError;
  PomodoroPhase get pomodoroPhase => throw _privateConstructorUsedError;
  int get pomodoroCycle => throw _privateConstructorUsedError;
  int get pomodoroBreakCycle => throw _privateConstructorUsedError;

  /// Serializes this FocusSession to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FocusSession
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FocusSessionCopyWith<FocusSession> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FocusSessionCopyWith<$Res> {
  factory $FocusSessionCopyWith(
    FocusSession value,
    $Res Function(FocusSession) then,
  ) = _$FocusSessionCopyWithImpl<$Res, FocusSession>;
  @useResult
  $Res call({
    String id,
    int targetDurationSeconds,
    int elapsedSeconds,
    SessionStatus status,
    bool isStrictMode,
    int xpEarned,
    int consistencyBreaks,
    DateTime? startTime,
    DateTime? endTime,
    String? category,
    bool pomodoroMode,
    PomodoroPhase pomodoroPhase,
    int pomodoroCycle,
    int pomodoroBreakCycle,
  });
}

/// @nodoc
class _$FocusSessionCopyWithImpl<$Res, $Val extends FocusSession>
    implements $FocusSessionCopyWith<$Res> {
  _$FocusSessionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FocusSession
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? targetDurationSeconds = null,
    Object? elapsedSeconds = null,
    Object? status = null,
    Object? isStrictMode = null,
    Object? xpEarned = null,
    Object? consistencyBreaks = null,
    Object? startTime = freezed,
    Object? endTime = freezed,
    Object? category = freezed,
    Object? pomodoroMode = null,
    Object? pomodoroPhase = null,
    Object? pomodoroCycle = null,
    Object? pomodoroBreakCycle = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            targetDurationSeconds: null == targetDurationSeconds
                ? _value.targetDurationSeconds
                : targetDurationSeconds // ignore: cast_nullable_to_non_nullable
                      as int,
            elapsedSeconds: null == elapsedSeconds
                ? _value.elapsedSeconds
                : elapsedSeconds // ignore: cast_nullable_to_non_nullable
                      as int,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as SessionStatus,
            isStrictMode: null == isStrictMode
                ? _value.isStrictMode
                : isStrictMode // ignore: cast_nullable_to_non_nullable
                      as bool,
            xpEarned: null == xpEarned
                ? _value.xpEarned
                : xpEarned // ignore: cast_nullable_to_non_nullable
                      as int,
            consistencyBreaks: null == consistencyBreaks
                ? _value.consistencyBreaks
                : consistencyBreaks // ignore: cast_nullable_to_non_nullable
                      as int,
            startTime: freezed == startTime
                ? _value.startTime
                : startTime // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            endTime: freezed == endTime
                ? _value.endTime
                : endTime // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            category: freezed == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as String?,
            pomodoroMode: null == pomodoroMode
                ? _value.pomodoroMode
                : pomodoroMode // ignore: cast_nullable_to_non_nullable
                      as bool,
            pomodoroPhase: null == pomodoroPhase
                ? _value.pomodoroPhase
                : pomodoroPhase // ignore: cast_nullable_to_non_nullable
                      as PomodoroPhase,
            pomodoroCycle: null == pomodoroCycle
                ? _value.pomodoroCycle
                : pomodoroCycle // ignore: cast_nullable_to_non_nullable
                      as int,
            pomodoroBreakCycle: null == pomodoroBreakCycle
                ? _value.pomodoroBreakCycle
                : pomodoroBreakCycle // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FocusSessionImplCopyWith<$Res>
    implements $FocusSessionCopyWith<$Res> {
  factory _$$FocusSessionImplCopyWith(
    _$FocusSessionImpl value,
    $Res Function(_$FocusSessionImpl) then,
  ) = __$$FocusSessionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    int targetDurationSeconds,
    int elapsedSeconds,
    SessionStatus status,
    bool isStrictMode,
    int xpEarned,
    int consistencyBreaks,
    DateTime? startTime,
    DateTime? endTime,
    String? category,
    bool pomodoroMode,
    PomodoroPhase pomodoroPhase,
    int pomodoroCycle,
    int pomodoroBreakCycle,
  });
}

/// @nodoc
class __$$FocusSessionImplCopyWithImpl<$Res>
    extends _$FocusSessionCopyWithImpl<$Res, _$FocusSessionImpl>
    implements _$$FocusSessionImplCopyWith<$Res> {
  __$$FocusSessionImplCopyWithImpl(
    _$FocusSessionImpl _value,
    $Res Function(_$FocusSessionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FocusSession
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? targetDurationSeconds = null,
    Object? elapsedSeconds = null,
    Object? status = null,
    Object? isStrictMode = null,
    Object? xpEarned = null,
    Object? consistencyBreaks = null,
    Object? startTime = freezed,
    Object? endTime = freezed,
    Object? category = freezed,
    Object? pomodoroMode = null,
    Object? pomodoroPhase = null,
    Object? pomodoroCycle = null,
    Object? pomodoroBreakCycle = null,
  }) {
    return _then(
      _$FocusSessionImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        targetDurationSeconds: null == targetDurationSeconds
            ? _value.targetDurationSeconds
            : targetDurationSeconds // ignore: cast_nullable_to_non_nullable
                  as int,
        elapsedSeconds: null == elapsedSeconds
            ? _value.elapsedSeconds
            : elapsedSeconds // ignore: cast_nullable_to_non_nullable
                  as int,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as SessionStatus,
        isStrictMode: null == isStrictMode
            ? _value.isStrictMode
            : isStrictMode // ignore: cast_nullable_to_non_nullable
                  as bool,
        xpEarned: null == xpEarned
            ? _value.xpEarned
            : xpEarned // ignore: cast_nullable_to_non_nullable
                  as int,
        consistencyBreaks: null == consistencyBreaks
            ? _value.consistencyBreaks
            : consistencyBreaks // ignore: cast_nullable_to_non_nullable
                  as int,
        startTime: freezed == startTime
            ? _value.startTime
            : startTime // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        endTime: freezed == endTime
            ? _value.endTime
            : endTime // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        category: freezed == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String?,
        pomodoroMode: null == pomodoroMode
            ? _value.pomodoroMode
            : pomodoroMode // ignore: cast_nullable_to_non_nullable
                  as bool,
        pomodoroPhase: null == pomodoroPhase
            ? _value.pomodoroPhase
            : pomodoroPhase // ignore: cast_nullable_to_non_nullable
                  as PomodoroPhase,
        pomodoroCycle: null == pomodoroCycle
            ? _value.pomodoroCycle
            : pomodoroCycle // ignore: cast_nullable_to_non_nullable
                  as int,
        pomodoroBreakCycle: null == pomodoroBreakCycle
            ? _value.pomodoroBreakCycle
            : pomodoroBreakCycle // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FocusSessionImpl implements _FocusSession {
  const _$FocusSessionImpl({
    required this.id,
    required this.targetDurationSeconds,
    required this.elapsedSeconds,
    this.status = SessionStatus.idle,
    this.isStrictMode = true,
    this.xpEarned = 0,
    this.consistencyBreaks = 0,
    this.startTime,
    this.endTime,
    this.category,
    this.pomodoroMode = false,
    this.pomodoroPhase = PomodoroPhase.focus,
    this.pomodoroCycle = 0,
    this.pomodoroBreakCycle = 0,
  });

  factory _$FocusSessionImpl.fromJson(Map<String, dynamic> json) =>
      _$$FocusSessionImplFromJson(json);

  @override
  final String id;
  @override
  final int targetDurationSeconds;
  @override
  final int elapsedSeconds;
  @override
  @JsonKey()
  final SessionStatus status;
  @override
  @JsonKey()
  final bool isStrictMode;
  @override
  @JsonKey()
  final int xpEarned;
  @override
  @JsonKey()
  final int consistencyBreaks;
  @override
  final DateTime? startTime;
  @override
  final DateTime? endTime;
  @override
  final String? category;
  @override
  @JsonKey()
  final bool pomodoroMode;
  @override
  @JsonKey()
  final PomodoroPhase pomodoroPhase;
  @override
  @JsonKey()
  final int pomodoroCycle;
  @override
  @JsonKey()
  final int pomodoroBreakCycle;

  @override
  String toString() {
    return 'FocusSession(id: $id, targetDurationSeconds: $targetDurationSeconds, elapsedSeconds: $elapsedSeconds, status: $status, isStrictMode: $isStrictMode, xpEarned: $xpEarned, consistencyBreaks: $consistencyBreaks, startTime: $startTime, endTime: $endTime, category: $category, pomodoroMode: $pomodoroMode, pomodoroPhase: $pomodoroPhase, pomodoroCycle: $pomodoroCycle, pomodoroBreakCycle: $pomodoroBreakCycle)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FocusSessionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.targetDurationSeconds, targetDurationSeconds) ||
                other.targetDurationSeconds == targetDurationSeconds) &&
            (identical(other.elapsedSeconds, elapsedSeconds) ||
                other.elapsedSeconds == elapsedSeconds) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.isStrictMode, isStrictMode) ||
                other.isStrictMode == isStrictMode) &&
            (identical(other.xpEarned, xpEarned) ||
                other.xpEarned == xpEarned) &&
            (identical(other.consistencyBreaks, consistencyBreaks) ||
                other.consistencyBreaks == consistencyBreaks) &&
            (identical(other.startTime, startTime) ||
                other.startTime == startTime) &&
            (identical(other.endTime, endTime) || other.endTime == endTime) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.pomodoroMode, pomodoroMode) ||
                other.pomodoroMode == pomodoroMode) &&
            (identical(other.pomodoroPhase, pomodoroPhase) ||
                other.pomodoroPhase == pomodoroPhase) &&
            (identical(other.pomodoroCycle, pomodoroCycle) ||
                other.pomodoroCycle == pomodoroCycle) &&
            (identical(other.pomodoroBreakCycle, pomodoroBreakCycle) ||
                other.pomodoroBreakCycle == pomodoroBreakCycle));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    targetDurationSeconds,
    elapsedSeconds,
    status,
    isStrictMode,
    xpEarned,
    consistencyBreaks,
    startTime,
    endTime,
    category,
    pomodoroMode,
    pomodoroPhase,
    pomodoroCycle,
    pomodoroBreakCycle,
  );

  /// Create a copy of FocusSession
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FocusSessionImplCopyWith<_$FocusSessionImpl> get copyWith =>
      __$$FocusSessionImplCopyWithImpl<_$FocusSessionImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FocusSessionImplToJson(this);
  }
}

abstract class _FocusSession implements FocusSession {
  const factory _FocusSession({
    required final String id,
    required final int targetDurationSeconds,
    required final int elapsedSeconds,
    final SessionStatus status,
    final bool isStrictMode,
    final int xpEarned,
    final int consistencyBreaks,
    final DateTime? startTime,
    final DateTime? endTime,
    final String? category,
    final bool pomodoroMode,
    final PomodoroPhase pomodoroPhase,
    final int pomodoroCycle,
    final int pomodoroBreakCycle,
  }) = _$FocusSessionImpl;

  factory _FocusSession.fromJson(Map<String, dynamic> json) =
      _$FocusSessionImpl.fromJson;

  @override
  String get id;
  @override
  int get targetDurationSeconds;
  @override
  int get elapsedSeconds;
  @override
  SessionStatus get status;
  @override
  bool get isStrictMode;
  @override
  int get xpEarned;
  @override
  int get consistencyBreaks;
  @override
  DateTime? get startTime;
  @override
  DateTime? get endTime;
  @override
  String? get category;
  @override
  bool get pomodoroMode;
  @override
  PomodoroPhase get pomodoroPhase;
  @override
  int get pomodoroCycle;
  @override
  int get pomodoroBreakCycle;

  /// Create a copy of FocusSession
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FocusSessionImplCopyWith<_$FocusSessionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
