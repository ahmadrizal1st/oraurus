// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

UserProfile _$UserProfileFromJson(Map<String, dynamic> json) {
  return _UserProfile.fromJson(json);
}

/// @nodoc
mixin _$UserProfile {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get pin => throw _privateConstructorUsedError;
  int get currentXp => throw _privateConstructorUsedError;
  int get currentLevel => throw _privateConstructorUsedError;
  String get stageName => throw _privateConstructorUsedError;
  int get currentStreak => throw _privateConstructorUsedError;
  int get longestStreak => throw _privateConstructorUsedError;
  int get totalFocusMinutes => throw _privateConstructorUsedError; // 48h 35m
  bool get notificationBlockingEnabled => throw _privateConstructorUsedError;
  bool get strictModeDefault => throw _privateConstructorUsedError;
  bool get isDarkMode => throw _privateConstructorUsedError;
  bool get soundEnabled => throw _privateConstructorUsedError;

  /// Serializes this UserProfile to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserProfile
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserProfileCopyWith<UserProfile> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserProfileCopyWith<$Res> {
  factory $UserProfileCopyWith(
    UserProfile value,
    $Res Function(UserProfile) then,
  ) = _$UserProfileCopyWithImpl<$Res, UserProfile>;
  @useResult
  $Res call({
    String id,
    String name,
    String pin,
    int currentXp,
    int currentLevel,
    String stageName,
    int currentStreak,
    int longestStreak,
    int totalFocusMinutes,
    bool notificationBlockingEnabled,
    bool strictModeDefault,
    bool isDarkMode,
    bool soundEnabled,
  });
}

/// @nodoc
class _$UserProfileCopyWithImpl<$Res, $Val extends UserProfile>
    implements $UserProfileCopyWith<$Res> {
  _$UserProfileCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserProfile
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? pin = null,
    Object? currentXp = null,
    Object? currentLevel = null,
    Object? stageName = null,
    Object? currentStreak = null,
    Object? longestStreak = null,
    Object? totalFocusMinutes = null,
    Object? notificationBlockingEnabled = null,
    Object? strictModeDefault = null,
    Object? isDarkMode = null,
    Object? soundEnabled = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            pin: null == pin
                ? _value.pin
                : pin // ignore: cast_nullable_to_non_nullable
                      as String,
            currentXp: null == currentXp
                ? _value.currentXp
                : currentXp // ignore: cast_nullable_to_non_nullable
                      as int,
            currentLevel: null == currentLevel
                ? _value.currentLevel
                : currentLevel // ignore: cast_nullable_to_non_nullable
                      as int,
            stageName: null == stageName
                ? _value.stageName
                : stageName // ignore: cast_nullable_to_non_nullable
                      as String,
            currentStreak: null == currentStreak
                ? _value.currentStreak
                : currentStreak // ignore: cast_nullable_to_non_nullable
                      as int,
            longestStreak: null == longestStreak
                ? _value.longestStreak
                : longestStreak // ignore: cast_nullable_to_non_nullable
                      as int,
            totalFocusMinutes: null == totalFocusMinutes
                ? _value.totalFocusMinutes
                : totalFocusMinutes // ignore: cast_nullable_to_non_nullable
                      as int,
            notificationBlockingEnabled: null == notificationBlockingEnabled
                ? _value.notificationBlockingEnabled
                : notificationBlockingEnabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            strictModeDefault: null == strictModeDefault
                ? _value.strictModeDefault
                : strictModeDefault // ignore: cast_nullable_to_non_nullable
                      as bool,
            isDarkMode: null == isDarkMode
                ? _value.isDarkMode
                : isDarkMode // ignore: cast_nullable_to_non_nullable
                      as bool,
            soundEnabled: null == soundEnabled
                ? _value.soundEnabled
                : soundEnabled // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$UserProfileImplCopyWith<$Res>
    implements $UserProfileCopyWith<$Res> {
  factory _$$UserProfileImplCopyWith(
    _$UserProfileImpl value,
    $Res Function(_$UserProfileImpl) then,
  ) = __$$UserProfileImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String pin,
    int currentXp,
    int currentLevel,
    String stageName,
    int currentStreak,
    int longestStreak,
    int totalFocusMinutes,
    bool notificationBlockingEnabled,
    bool strictModeDefault,
    bool isDarkMode,
    bool soundEnabled,
  });
}

/// @nodoc
class __$$UserProfileImplCopyWithImpl<$Res>
    extends _$UserProfileCopyWithImpl<$Res, _$UserProfileImpl>
    implements _$$UserProfileImplCopyWith<$Res> {
  __$$UserProfileImplCopyWithImpl(
    _$UserProfileImpl _value,
    $Res Function(_$UserProfileImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UserProfile
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? pin = null,
    Object? currentXp = null,
    Object? currentLevel = null,
    Object? stageName = null,
    Object? currentStreak = null,
    Object? longestStreak = null,
    Object? totalFocusMinutes = null,
    Object? notificationBlockingEnabled = null,
    Object? strictModeDefault = null,
    Object? isDarkMode = null,
    Object? soundEnabled = null,
  }) {
    return _then(
      _$UserProfileImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        pin: null == pin
            ? _value.pin
            : pin // ignore: cast_nullable_to_non_nullable
                  as String,
        currentXp: null == currentXp
            ? _value.currentXp
            : currentXp // ignore: cast_nullable_to_non_nullable
                  as int,
        currentLevel: null == currentLevel
            ? _value.currentLevel
            : currentLevel // ignore: cast_nullable_to_non_nullable
                  as int,
        stageName: null == stageName
            ? _value.stageName
            : stageName // ignore: cast_nullable_to_non_nullable
                  as String,
        currentStreak: null == currentStreak
            ? _value.currentStreak
            : currentStreak // ignore: cast_nullable_to_non_nullable
                  as int,
        longestStreak: null == longestStreak
            ? _value.longestStreak
            : longestStreak // ignore: cast_nullable_to_non_nullable
                  as int,
        totalFocusMinutes: null == totalFocusMinutes
            ? _value.totalFocusMinutes
            : totalFocusMinutes // ignore: cast_nullable_to_non_nullable
                  as int,
        notificationBlockingEnabled: null == notificationBlockingEnabled
            ? _value.notificationBlockingEnabled
            : notificationBlockingEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        strictModeDefault: null == strictModeDefault
            ? _value.strictModeDefault
            : strictModeDefault // ignore: cast_nullable_to_non_nullable
                  as bool,
        isDarkMode: null == isDarkMode
            ? _value.isDarkMode
            : isDarkMode // ignore: cast_nullable_to_non_nullable
                  as bool,
        soundEnabled: null == soundEnabled
            ? _value.soundEnabled
            : soundEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UserProfileImpl implements _UserProfile {
  const _$UserProfileImpl({
    required this.id,
    required this.name,
    this.pin = '1234',
    this.currentXp = 2450,
    this.currentLevel = 7,
    this.stageName = 'Baby Rex',
    this.currentStreak = 12,
    this.longestStreak = 18,
    this.totalFocusMinutes = 2915,
    this.notificationBlockingEnabled = true,
    this.strictModeDefault = true,
    this.isDarkMode = false,
    this.soundEnabled = true,
  });

  factory _$UserProfileImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserProfileImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  @JsonKey()
  final String pin;
  @override
  @JsonKey()
  final int currentXp;
  @override
  @JsonKey()
  final int currentLevel;
  @override
  @JsonKey()
  final String stageName;
  @override
  @JsonKey()
  final int currentStreak;
  @override
  @JsonKey()
  final int longestStreak;
  @override
  @JsonKey()
  final int totalFocusMinutes;
  // 48h 35m
  @override
  @JsonKey()
  final bool notificationBlockingEnabled;
  @override
  @JsonKey()
  final bool strictModeDefault;
  @override
  @JsonKey()
  final bool isDarkMode;
  @override
  @JsonKey()
  final bool soundEnabled;

  @override
  String toString() {
    return 'UserProfile(id: $id, name: $name, pin: $pin, currentXp: $currentXp, currentLevel: $currentLevel, stageName: $stageName, currentStreak: $currentStreak, longestStreak: $longestStreak, totalFocusMinutes: $totalFocusMinutes, notificationBlockingEnabled: $notificationBlockingEnabled, strictModeDefault: $strictModeDefault, isDarkMode: $isDarkMode, soundEnabled: $soundEnabled)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserProfileImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.pin, pin) || other.pin == pin) &&
            (identical(other.currentXp, currentXp) ||
                other.currentXp == currentXp) &&
            (identical(other.currentLevel, currentLevel) ||
                other.currentLevel == currentLevel) &&
            (identical(other.stageName, stageName) ||
                other.stageName == stageName) &&
            (identical(other.currentStreak, currentStreak) ||
                other.currentStreak == currentStreak) &&
            (identical(other.longestStreak, longestStreak) ||
                other.longestStreak == longestStreak) &&
            (identical(other.totalFocusMinutes, totalFocusMinutes) ||
                other.totalFocusMinutes == totalFocusMinutes) &&
            (identical(
                  other.notificationBlockingEnabled,
                  notificationBlockingEnabled,
                ) ||
                other.notificationBlockingEnabled ==
                    notificationBlockingEnabled) &&
            (identical(other.strictModeDefault, strictModeDefault) ||
                other.strictModeDefault == strictModeDefault) &&
            (identical(other.isDarkMode, isDarkMode) ||
                other.isDarkMode == isDarkMode) &&
            (identical(other.soundEnabled, soundEnabled) ||
                other.soundEnabled == soundEnabled));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    pin,
    currentXp,
    currentLevel,
    stageName,
    currentStreak,
    longestStreak,
    totalFocusMinutes,
    notificationBlockingEnabled,
    strictModeDefault,
    isDarkMode,
    soundEnabled,
  );

  /// Create a copy of UserProfile
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserProfileImplCopyWith<_$UserProfileImpl> get copyWith =>
      __$$UserProfileImplCopyWithImpl<_$UserProfileImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserProfileImplToJson(this);
  }
}

abstract class _UserProfile implements UserProfile {
  const factory _UserProfile({
    required final String id,
    required final String name,
    final String pin,
    final int currentXp,
    final int currentLevel,
    final String stageName,
    final int currentStreak,
    final int longestStreak,
    final int totalFocusMinutes,
    final bool notificationBlockingEnabled,
    final bool strictModeDefault,
    final bool isDarkMode,
    final bool soundEnabled,
  }) = _$UserProfileImpl;

  factory _UserProfile.fromJson(Map<String, dynamic> json) =
      _$UserProfileImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get pin;
  @override
  int get currentXp;
  @override
  int get currentLevel;
  @override
  String get stageName;
  @override
  int get currentStreak;
  @override
  int get longestStreak;
  @override
  int get totalFocusMinutes; // 48h 35m
  @override
  bool get notificationBlockingEnabled;
  @override
  bool get strictModeDefault;
  @override
  bool get isDarkMode;
  @override
  bool get soundEnabled;

  /// Create a copy of UserProfile
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserProfileImplCopyWith<_$UserProfileImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
