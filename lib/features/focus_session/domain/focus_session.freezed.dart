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
  DateTime? get startTime => throw _privateConstructorUsedError;
  DateTime? get endTime => throw _privateConstructorUsedError;
  String? get category => throw _privateConstructorUsedError;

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
    DateTime? startTime,
    DateTime? endTime,
    String? category,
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
    Object? startTime = freezed,
    Object? endTime = freezed,
    Object? category = freezed,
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
    DateTime? startTime,
    DateTime? endTime,
    String? category,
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
    Object? startTime = freezed,
    Object? endTime = freezed,
    Object? category = freezed,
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
    this.startTime,
    this.endTime,
    this.category,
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
  final DateTime? startTime;
  @override
  final DateTime? endTime;
  @override
  final String? category;

  @override
  String toString() {
    return 'FocusSession(id: $id, targetDurationSeconds: $targetDurationSeconds, elapsedSeconds: $elapsedSeconds, status: $status, isStrictMode: $isStrictMode, xpEarned: $xpEarned, startTime: $startTime, endTime: $endTime, category: $category)';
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
            (identical(other.startTime, startTime) ||
                other.startTime == startTime) &&
            (identical(other.endTime, endTime) || other.endTime == endTime) &&
            (identical(other.category, category) ||
                other.category == category));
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
    startTime,
    endTime,
    category,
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
    final DateTime? startTime,
    final DateTime? endTime,
    final String? category,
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
  DateTime? get startTime;
  @override
  DateTime? get endTime;
  @override
  String? get category;

  /// Create a copy of FocusSession
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FocusSessionImplCopyWith<_$FocusSessionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
