// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'focus_session_log.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

FocusSessionLog _$FocusSessionLogFromJson(Map<String, dynamic> json) {
  return _FocusSessionLog.fromJson(json);
}

/// @nodoc
mixin _$FocusSessionLog {
  String get id => throw _privateConstructorUsedError;
  DateTime get timestamp => throw _privateConstructorUsedError;
  int get durationMinutes => throw _privateConstructorUsedError;
  bool get isStrictMode => throw _privateConstructorUsedError;
  int get xpEarned => throw _privateConstructorUsedError;
  bool get isCompleted => throw _privateConstructorUsedError;
  bool get isPomodoro => throw _privateConstructorUsedError;
  int get pomodoroSessions => throw _privateConstructorUsedError;

  /// Serializes this FocusSessionLog to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FocusSessionLog
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FocusSessionLogCopyWith<FocusSessionLog> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FocusSessionLogCopyWith<$Res> {
  factory $FocusSessionLogCopyWith(
    FocusSessionLog value,
    $Res Function(FocusSessionLog) then,
  ) = _$FocusSessionLogCopyWithImpl<$Res, FocusSessionLog>;
  @useResult
  $Res call({
    String id,
    DateTime timestamp,
    int durationMinutes,
    bool isStrictMode,
    int xpEarned,
    bool isCompleted,
    bool isPomodoro,
    int pomodoroSessions,
  });
}

/// @nodoc
class _$FocusSessionLogCopyWithImpl<$Res, $Val extends FocusSessionLog>
    implements $FocusSessionLogCopyWith<$Res> {
  _$FocusSessionLogCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FocusSessionLog
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? timestamp = null,
    Object? durationMinutes = null,
    Object? isStrictMode = null,
    Object? xpEarned = null,
    Object? isCompleted = null,
    Object? isPomodoro = null,
    Object? pomodoroSessions = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            timestamp: null == timestamp
                ? _value.timestamp
                : timestamp // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            durationMinutes: null == durationMinutes
                ? _value.durationMinutes
                : durationMinutes // ignore: cast_nullable_to_non_nullable
                      as int,
            isStrictMode: null == isStrictMode
                ? _value.isStrictMode
                : isStrictMode // ignore: cast_nullable_to_non_nullable
                      as bool,
            xpEarned: null == xpEarned
                ? _value.xpEarned
                : xpEarned // ignore: cast_nullable_to_non_nullable
                      as int,
            isCompleted: null == isCompleted
                ? _value.isCompleted
                : isCompleted // ignore: cast_nullable_to_non_nullable
                      as bool,
            isPomodoro: null == isPomodoro
                ? _value.isPomodoro
                : isPomodoro // ignore: cast_nullable_to_non_nullable
                      as bool,
            pomodoroSessions: null == pomodoroSessions
                ? _value.pomodoroSessions
                : pomodoroSessions // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FocusSessionLogImplCopyWith<$Res>
    implements $FocusSessionLogCopyWith<$Res> {
  factory _$$FocusSessionLogImplCopyWith(
    _$FocusSessionLogImpl value,
    $Res Function(_$FocusSessionLogImpl) then,
  ) = __$$FocusSessionLogImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    DateTime timestamp,
    int durationMinutes,
    bool isStrictMode,
    int xpEarned,
    bool isCompleted,
    bool isPomodoro,
    int pomodoroSessions,
  });
}

/// @nodoc
class __$$FocusSessionLogImplCopyWithImpl<$Res>
    extends _$FocusSessionLogCopyWithImpl<$Res, _$FocusSessionLogImpl>
    implements _$$FocusSessionLogImplCopyWith<$Res> {
  __$$FocusSessionLogImplCopyWithImpl(
    _$FocusSessionLogImpl _value,
    $Res Function(_$FocusSessionLogImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FocusSessionLog
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? timestamp = null,
    Object? durationMinutes = null,
    Object? isStrictMode = null,
    Object? xpEarned = null,
    Object? isCompleted = null,
    Object? isPomodoro = null,
    Object? pomodoroSessions = null,
  }) {
    return _then(
      _$FocusSessionLogImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        timestamp: null == timestamp
            ? _value.timestamp
            : timestamp // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        durationMinutes: null == durationMinutes
            ? _value.durationMinutes
            : durationMinutes // ignore: cast_nullable_to_non_nullable
                  as int,
        isStrictMode: null == isStrictMode
            ? _value.isStrictMode
            : isStrictMode // ignore: cast_nullable_to_non_nullable
                  as bool,
        xpEarned: null == xpEarned
            ? _value.xpEarned
            : xpEarned // ignore: cast_nullable_to_non_nullable
                  as int,
        isCompleted: null == isCompleted
            ? _value.isCompleted
            : isCompleted // ignore: cast_nullable_to_non_nullable
                  as bool,
        isPomodoro: null == isPomodoro
            ? _value.isPomodoro
            : isPomodoro // ignore: cast_nullable_to_non_nullable
                  as bool,
        pomodoroSessions: null == pomodoroSessions
            ? _value.pomodoroSessions
            : pomodoroSessions // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FocusSessionLogImpl implements _FocusSessionLog {
  const _$FocusSessionLogImpl({
    required this.id,
    required this.timestamp,
    required this.durationMinutes,
    required this.isStrictMode,
    required this.xpEarned,
    this.isCompleted = true,
    this.isPomodoro = false,
    this.pomodoroSessions = 0,
  });

  factory _$FocusSessionLogImpl.fromJson(Map<String, dynamic> json) =>
      _$$FocusSessionLogImplFromJson(json);

  @override
  final String id;
  @override
  final DateTime timestamp;
  @override
  final int durationMinutes;
  @override
  final bool isStrictMode;
  @override
  final int xpEarned;
  @override
  @JsonKey()
  final bool isCompleted;
  @override
  @JsonKey()
  final bool isPomodoro;
  @override
  @JsonKey()
  final int pomodoroSessions;

  @override
  String toString() {
    return 'FocusSessionLog(id: $id, timestamp: $timestamp, durationMinutes: $durationMinutes, isStrictMode: $isStrictMode, xpEarned: $xpEarned, isCompleted: $isCompleted, isPomodoro: $isPomodoro, pomodoroSessions: $pomodoroSessions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FocusSessionLogImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.durationMinutes, durationMinutes) ||
                other.durationMinutes == durationMinutes) &&
            (identical(other.isStrictMode, isStrictMode) ||
                other.isStrictMode == isStrictMode) &&
            (identical(other.xpEarned, xpEarned) ||
                other.xpEarned == xpEarned) &&
            (identical(other.isCompleted, isCompleted) ||
                other.isCompleted == isCompleted) &&
            (identical(other.isPomodoro, isPomodoro) ||
                other.isPomodoro == isPomodoro) &&
            (identical(other.pomodoroSessions, pomodoroSessions) ||
                other.pomodoroSessions == pomodoroSessions));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    timestamp,
    durationMinutes,
    isStrictMode,
    xpEarned,
    isCompleted,
    isPomodoro,
    pomodoroSessions,
  );

  /// Create a copy of FocusSessionLog
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FocusSessionLogImplCopyWith<_$FocusSessionLogImpl> get copyWith =>
      __$$FocusSessionLogImplCopyWithImpl<_$FocusSessionLogImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$FocusSessionLogImplToJson(this);
  }
}

abstract class _FocusSessionLog implements FocusSessionLog {
  const factory _FocusSessionLog({
    required final String id,
    required final DateTime timestamp,
    required final int durationMinutes,
    required final bool isStrictMode,
    required final int xpEarned,
    final bool isCompleted,
    final bool isPomodoro,
    final int pomodoroSessions,
  }) = _$FocusSessionLogImpl;

  factory _FocusSessionLog.fromJson(Map<String, dynamic> json) =
      _$FocusSessionLogImpl.fromJson;

  @override
  String get id;
  @override
  DateTime get timestamp;
  @override
  int get durationMinutes;
  @override
  bool get isStrictMode;
  @override
  int get xpEarned;
  @override
  bool get isCompleted;
  @override
  bool get isPomodoro;
  @override
  int get pomodoroSessions;

  /// Create a copy of FocusSessionLog
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FocusSessionLogImplCopyWith<_$FocusSessionLogImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
