// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pomodoro_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

PomodoroConfig _$PomodoroConfigFromJson(Map<String, dynamic> json) {
  return _PomodoroConfig.fromJson(json);
}

/// @nodoc
mixin _$PomodoroConfig {
  int get focusMinutes => throw _privateConstructorUsedError;
  int get shortBreakMinutes => throw _privateConstructorUsedError;
  int get longBreakMinutes => throw _privateConstructorUsedError;
  int get sessionsPerSet => throw _privateConstructorUsedError;
  bool get autoStartBreaks => throw _privateConstructorUsedError;
  bool get autoStartFocus => throw _privateConstructorUsedError;

  /// Serializes this PomodoroConfig to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PomodoroConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PomodoroConfigCopyWith<PomodoroConfig> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PomodoroConfigCopyWith<$Res> {
  factory $PomodoroConfigCopyWith(
    PomodoroConfig value,
    $Res Function(PomodoroConfig) then,
  ) = _$PomodoroConfigCopyWithImpl<$Res, PomodoroConfig>;
  @useResult
  $Res call({
    int focusMinutes,
    int shortBreakMinutes,
    int longBreakMinutes,
    int sessionsPerSet,
    bool autoStartBreaks,
    bool autoStartFocus,
  });
}

/// @nodoc
class _$PomodoroConfigCopyWithImpl<$Res, $Val extends PomodoroConfig>
    implements $PomodoroConfigCopyWith<$Res> {
  _$PomodoroConfigCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PomodoroConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? focusMinutes = null,
    Object? shortBreakMinutes = null,
    Object? longBreakMinutes = null,
    Object? sessionsPerSet = null,
    Object? autoStartBreaks = null,
    Object? autoStartFocus = null,
  }) {
    return _then(
      _value.copyWith(
            focusMinutes: null == focusMinutes
                ? _value.focusMinutes
                : focusMinutes // ignore: cast_nullable_to_non_nullable
                      as int,
            shortBreakMinutes: null == shortBreakMinutes
                ? _value.shortBreakMinutes
                : shortBreakMinutes // ignore: cast_nullable_to_non_nullable
                      as int,
            longBreakMinutes: null == longBreakMinutes
                ? _value.longBreakMinutes
                : longBreakMinutes // ignore: cast_nullable_to_non_nullable
                      as int,
            sessionsPerSet: null == sessionsPerSet
                ? _value.sessionsPerSet
                : sessionsPerSet // ignore: cast_nullable_to_non_nullable
                      as int,
            autoStartBreaks: null == autoStartBreaks
                ? _value.autoStartBreaks
                : autoStartBreaks // ignore: cast_nullable_to_non_nullable
                      as bool,
            autoStartFocus: null == autoStartFocus
                ? _value.autoStartFocus
                : autoStartFocus // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PomodoroConfigImplCopyWith<$Res>
    implements $PomodoroConfigCopyWith<$Res> {
  factory _$$PomodoroConfigImplCopyWith(
    _$PomodoroConfigImpl value,
    $Res Function(_$PomodoroConfigImpl) then,
  ) = __$$PomodoroConfigImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int focusMinutes,
    int shortBreakMinutes,
    int longBreakMinutes,
    int sessionsPerSet,
    bool autoStartBreaks,
    bool autoStartFocus,
  });
}

/// @nodoc
class __$$PomodoroConfigImplCopyWithImpl<$Res>
    extends _$PomodoroConfigCopyWithImpl<$Res, _$PomodoroConfigImpl>
    implements _$$PomodoroConfigImplCopyWith<$Res> {
  __$$PomodoroConfigImplCopyWithImpl(
    _$PomodoroConfigImpl _value,
    $Res Function(_$PomodoroConfigImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PomodoroConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? focusMinutes = null,
    Object? shortBreakMinutes = null,
    Object? longBreakMinutes = null,
    Object? sessionsPerSet = null,
    Object? autoStartBreaks = null,
    Object? autoStartFocus = null,
  }) {
    return _then(
      _$PomodoroConfigImpl(
        focusMinutes: null == focusMinutes
            ? _value.focusMinutes
            : focusMinutes // ignore: cast_nullable_to_non_nullable
                  as int,
        shortBreakMinutes: null == shortBreakMinutes
            ? _value.shortBreakMinutes
            : shortBreakMinutes // ignore: cast_nullable_to_non_nullable
                  as int,
        longBreakMinutes: null == longBreakMinutes
            ? _value.longBreakMinutes
            : longBreakMinutes // ignore: cast_nullable_to_non_nullable
                  as int,
        sessionsPerSet: null == sessionsPerSet
            ? _value.sessionsPerSet
            : sessionsPerSet // ignore: cast_nullable_to_non_nullable
                  as int,
        autoStartBreaks: null == autoStartBreaks
            ? _value.autoStartBreaks
            : autoStartBreaks // ignore: cast_nullable_to_non_nullable
                  as bool,
        autoStartFocus: null == autoStartFocus
            ? _value.autoStartFocus
            : autoStartFocus // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PomodoroConfigImpl implements _PomodoroConfig {
  const _$PomodoroConfigImpl({
    this.focusMinutes = 25,
    this.shortBreakMinutes = 5,
    this.longBreakMinutes = 15,
    this.sessionsPerSet = 4,
    this.autoStartBreaks = true,
    this.autoStartFocus = true,
  });

  factory _$PomodoroConfigImpl.fromJson(Map<String, dynamic> json) =>
      _$$PomodoroConfigImplFromJson(json);

  @override
  @JsonKey()
  final int focusMinutes;
  @override
  @JsonKey()
  final int shortBreakMinutes;
  @override
  @JsonKey()
  final int longBreakMinutes;
  @override
  @JsonKey()
  final int sessionsPerSet;
  @override
  @JsonKey()
  final bool autoStartBreaks;
  @override
  @JsonKey()
  final bool autoStartFocus;

  @override
  String toString() {
    return 'PomodoroConfig(focusMinutes: $focusMinutes, shortBreakMinutes: $shortBreakMinutes, longBreakMinutes: $longBreakMinutes, sessionsPerSet: $sessionsPerSet, autoStartBreaks: $autoStartBreaks, autoStartFocus: $autoStartFocus)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PomodoroConfigImpl &&
            (identical(other.focusMinutes, focusMinutes) ||
                other.focusMinutes == focusMinutes) &&
            (identical(other.shortBreakMinutes, shortBreakMinutes) ||
                other.shortBreakMinutes == shortBreakMinutes) &&
            (identical(other.longBreakMinutes, longBreakMinutes) ||
                other.longBreakMinutes == longBreakMinutes) &&
            (identical(other.sessionsPerSet, sessionsPerSet) ||
                other.sessionsPerSet == sessionsPerSet) &&
            (identical(other.autoStartBreaks, autoStartBreaks) ||
                other.autoStartBreaks == autoStartBreaks) &&
            (identical(other.autoStartFocus, autoStartFocus) ||
                other.autoStartFocus == autoStartFocus));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    focusMinutes,
    shortBreakMinutes,
    longBreakMinutes,
    sessionsPerSet,
    autoStartBreaks,
    autoStartFocus,
  );

  /// Create a copy of PomodoroConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PomodoroConfigImplCopyWith<_$PomodoroConfigImpl> get copyWith =>
      __$$PomodoroConfigImplCopyWithImpl<_$PomodoroConfigImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PomodoroConfigImplToJson(this);
  }
}

abstract class _PomodoroConfig implements PomodoroConfig {
  const factory _PomodoroConfig({
    final int focusMinutes,
    final int shortBreakMinutes,
    final int longBreakMinutes,
    final int sessionsPerSet,
    final bool autoStartBreaks,
    final bool autoStartFocus,
  }) = _$PomodoroConfigImpl;

  factory _PomodoroConfig.fromJson(Map<String, dynamic> json) =
      _$PomodoroConfigImpl.fromJson;

  @override
  int get focusMinutes;
  @override
  int get shortBreakMinutes;
  @override
  int get longBreakMinutes;
  @override
  int get sessionsPerSet;
  @override
  bool get autoStartBreaks;
  @override
  bool get autoStartFocus;

  /// Create a copy of PomodoroConfig
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PomodoroConfigImplCopyWith<_$PomodoroConfigImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
