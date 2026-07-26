// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session_stats.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AchievementBadge _$AchievementBadgeFromJson(Map<String, dynamic> json) {
  return _AchievementBadge.fromJson(json);
}

/// @nodoc
mixin _$AchievementBadge {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get iconAsset => throw _privateConstructorUsedError;
  bool get isUnlocked => throw _privateConstructorUsedError;
  DateTime? get unlockedAt => throw _privateConstructorUsedError;
  int get currentProgress => throw _privateConstructorUsedError;
  int get targetProgress => throw _privateConstructorUsedError;
  String get progressUnit => throw _privateConstructorUsedError;

  /// Serializes this AchievementBadge to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AchievementBadge
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AchievementBadgeCopyWith<AchievementBadge> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AchievementBadgeCopyWith<$Res> {
  factory $AchievementBadgeCopyWith(
    AchievementBadge value,
    $Res Function(AchievementBadge) then,
  ) = _$AchievementBadgeCopyWithImpl<$Res, AchievementBadge>;
  @useResult
  $Res call({
    String id,
    String title,
    String description,
    String iconAsset,
    bool isUnlocked,
    DateTime? unlockedAt,
    int currentProgress,
    int targetProgress,
    String progressUnit,
  });
}

/// @nodoc
class _$AchievementBadgeCopyWithImpl<$Res, $Val extends AchievementBadge>
    implements $AchievementBadgeCopyWith<$Res> {
  _$AchievementBadgeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AchievementBadge
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? iconAsset = null,
    Object? isUnlocked = null,
    Object? unlockedAt = freezed,
    Object? currentProgress = null,
    Object? targetProgress = null,
    Object? progressUnit = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            iconAsset: null == iconAsset
                ? _value.iconAsset
                : iconAsset // ignore: cast_nullable_to_non_nullable
                      as String,
            isUnlocked: null == isUnlocked
                ? _value.isUnlocked
                : isUnlocked // ignore: cast_nullable_to_non_nullable
                      as bool,
            unlockedAt: freezed == unlockedAt
                ? _value.unlockedAt
                : unlockedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            currentProgress: null == currentProgress
                ? _value.currentProgress
                : currentProgress // ignore: cast_nullable_to_non_nullable
                      as int,
            targetProgress: null == targetProgress
                ? _value.targetProgress
                : targetProgress // ignore: cast_nullable_to_non_nullable
                      as int,
            progressUnit: null == progressUnit
                ? _value.progressUnit
                : progressUnit // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AchievementBadgeImplCopyWith<$Res>
    implements $AchievementBadgeCopyWith<$Res> {
  factory _$$AchievementBadgeImplCopyWith(
    _$AchievementBadgeImpl value,
    $Res Function(_$AchievementBadgeImpl) then,
  ) = __$$AchievementBadgeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String title,
    String description,
    String iconAsset,
    bool isUnlocked,
    DateTime? unlockedAt,
    int currentProgress,
    int targetProgress,
    String progressUnit,
  });
}

/// @nodoc
class __$$AchievementBadgeImplCopyWithImpl<$Res>
    extends _$AchievementBadgeCopyWithImpl<$Res, _$AchievementBadgeImpl>
    implements _$$AchievementBadgeImplCopyWith<$Res> {
  __$$AchievementBadgeImplCopyWithImpl(
    _$AchievementBadgeImpl _value,
    $Res Function(_$AchievementBadgeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AchievementBadge
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? iconAsset = null,
    Object? isUnlocked = null,
    Object? unlockedAt = freezed,
    Object? currentProgress = null,
    Object? targetProgress = null,
    Object? progressUnit = null,
  }) {
    return _then(
      _$AchievementBadgeImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        iconAsset: null == iconAsset
            ? _value.iconAsset
            : iconAsset // ignore: cast_nullable_to_non_nullable
                  as String,
        isUnlocked: null == isUnlocked
            ? _value.isUnlocked
            : isUnlocked // ignore: cast_nullable_to_non_nullable
                  as bool,
        unlockedAt: freezed == unlockedAt
            ? _value.unlockedAt
            : unlockedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        currentProgress: null == currentProgress
            ? _value.currentProgress
            : currentProgress // ignore: cast_nullable_to_non_nullable
                  as int,
        targetProgress: null == targetProgress
            ? _value.targetProgress
            : targetProgress // ignore: cast_nullable_to_non_nullable
                  as int,
        progressUnit: null == progressUnit
            ? _value.progressUnit
            : progressUnit // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AchievementBadgeImpl implements _AchievementBadge {
  const _$AchievementBadgeImpl({
    required this.id,
    required this.title,
    required this.description,
    required this.iconAsset,
    this.isUnlocked = false,
    this.unlockedAt,
    this.currentProgress = 0,
    this.targetProgress = 1,
    this.progressUnit = '',
  });

  factory _$AchievementBadgeImpl.fromJson(Map<String, dynamic> json) =>
      _$$AchievementBadgeImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String description;
  @override
  final String iconAsset;
  @override
  @JsonKey()
  final bool isUnlocked;
  @override
  final DateTime? unlockedAt;
  @override
  @JsonKey()
  final int currentProgress;
  @override
  @JsonKey()
  final int targetProgress;
  @override
  @JsonKey()
  final String progressUnit;

  @override
  String toString() {
    return 'AchievementBadge(id: $id, title: $title, description: $description, iconAsset: $iconAsset, isUnlocked: $isUnlocked, unlockedAt: $unlockedAt, currentProgress: $currentProgress, targetProgress: $targetProgress, progressUnit: $progressUnit)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AchievementBadgeImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.iconAsset, iconAsset) ||
                other.iconAsset == iconAsset) &&
            (identical(other.isUnlocked, isUnlocked) ||
                other.isUnlocked == isUnlocked) &&
            (identical(other.unlockedAt, unlockedAt) ||
                other.unlockedAt == unlockedAt) &&
            (identical(other.currentProgress, currentProgress) ||
                other.currentProgress == currentProgress) &&
            (identical(other.targetProgress, targetProgress) ||
                other.targetProgress == targetProgress) &&
            (identical(other.progressUnit, progressUnit) ||
                other.progressUnit == progressUnit));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    title,
    description,
    iconAsset,
    isUnlocked,
    unlockedAt,
    currentProgress,
    targetProgress,
    progressUnit,
  );

  /// Create a copy of AchievementBadge
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AchievementBadgeImplCopyWith<_$AchievementBadgeImpl> get copyWith =>
      __$$AchievementBadgeImplCopyWithImpl<_$AchievementBadgeImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AchievementBadgeImplToJson(this);
  }
}

abstract class _AchievementBadge implements AchievementBadge {
  const factory _AchievementBadge({
    required final String id,
    required final String title,
    required final String description,
    required final String iconAsset,
    final bool isUnlocked,
    final DateTime? unlockedAt,
    final int currentProgress,
    final int targetProgress,
    final String progressUnit,
  }) = _$AchievementBadgeImpl;

  factory _AchievementBadge.fromJson(Map<String, dynamic> json) =
      _$AchievementBadgeImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String get description;
  @override
  String get iconAsset;
  @override
  bool get isUnlocked;
  @override
  DateTime? get unlockedAt;
  @override
  int get currentProgress;
  @override
  int get targetProgress;
  @override
  String get progressUnit;

  /// Create a copy of AchievementBadge
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AchievementBadgeImplCopyWith<_$AchievementBadgeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DailyFocusStat _$DailyFocusStatFromJson(Map<String, dynamic> json) {
  return _DailyFocusStat.fromJson(json);
}

/// @nodoc
mixin _$DailyFocusStat {
  String get dayName => throw _privateConstructorUsedError; // Mon, Tue, etc.
  int get focusMinutes => throw _privateConstructorUsedError;
  bool get isToday => throw _privateConstructorUsedError;
  bool get hasCompletedSession => throw _privateConstructorUsedError;

  /// Serializes this DailyFocusStat to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DailyFocusStat
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DailyFocusStatCopyWith<DailyFocusStat> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DailyFocusStatCopyWith<$Res> {
  factory $DailyFocusStatCopyWith(
    DailyFocusStat value,
    $Res Function(DailyFocusStat) then,
  ) = _$DailyFocusStatCopyWithImpl<$Res, DailyFocusStat>;
  @useResult
  $Res call({
    String dayName,
    int focusMinutes,
    bool isToday,
    bool hasCompletedSession,
  });
}

/// @nodoc
class _$DailyFocusStatCopyWithImpl<$Res, $Val extends DailyFocusStat>
    implements $DailyFocusStatCopyWith<$Res> {
  _$DailyFocusStatCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DailyFocusStat
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dayName = null,
    Object? focusMinutes = null,
    Object? isToday = null,
    Object? hasCompletedSession = null,
  }) {
    return _then(
      _value.copyWith(
            dayName: null == dayName
                ? _value.dayName
                : dayName // ignore: cast_nullable_to_non_nullable
                      as String,
            focusMinutes: null == focusMinutes
                ? _value.focusMinutes
                : focusMinutes // ignore: cast_nullable_to_non_nullable
                      as int,
            isToday: null == isToday
                ? _value.isToday
                : isToday // ignore: cast_nullable_to_non_nullable
                      as bool,
            hasCompletedSession: null == hasCompletedSession
                ? _value.hasCompletedSession
                : hasCompletedSession // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DailyFocusStatImplCopyWith<$Res>
    implements $DailyFocusStatCopyWith<$Res> {
  factory _$$DailyFocusStatImplCopyWith(
    _$DailyFocusStatImpl value,
    $Res Function(_$DailyFocusStatImpl) then,
  ) = __$$DailyFocusStatImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String dayName,
    int focusMinutes,
    bool isToday,
    bool hasCompletedSession,
  });
}

/// @nodoc
class __$$DailyFocusStatImplCopyWithImpl<$Res>
    extends _$DailyFocusStatCopyWithImpl<$Res, _$DailyFocusStatImpl>
    implements _$$DailyFocusStatImplCopyWith<$Res> {
  __$$DailyFocusStatImplCopyWithImpl(
    _$DailyFocusStatImpl _value,
    $Res Function(_$DailyFocusStatImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DailyFocusStat
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dayName = null,
    Object? focusMinutes = null,
    Object? isToday = null,
    Object? hasCompletedSession = null,
  }) {
    return _then(
      _$DailyFocusStatImpl(
        dayName: null == dayName
            ? _value.dayName
            : dayName // ignore: cast_nullable_to_non_nullable
                  as String,
        focusMinutes: null == focusMinutes
            ? _value.focusMinutes
            : focusMinutes // ignore: cast_nullable_to_non_nullable
                  as int,
        isToday: null == isToday
            ? _value.isToday
            : isToday // ignore: cast_nullable_to_non_nullable
                  as bool,
        hasCompletedSession: null == hasCompletedSession
            ? _value.hasCompletedSession
            : hasCompletedSession // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DailyFocusStatImpl implements _DailyFocusStat {
  const _$DailyFocusStatImpl({
    required this.dayName,
    required this.focusMinutes,
    this.isToday = false,
    this.hasCompletedSession = true,
  });

  factory _$DailyFocusStatImpl.fromJson(Map<String, dynamic> json) =>
      _$$DailyFocusStatImplFromJson(json);

  @override
  final String dayName;
  // Mon, Tue, etc.
  @override
  final int focusMinutes;
  @override
  @JsonKey()
  final bool isToday;
  @override
  @JsonKey()
  final bool hasCompletedSession;

  @override
  String toString() {
    return 'DailyFocusStat(dayName: $dayName, focusMinutes: $focusMinutes, isToday: $isToday, hasCompletedSession: $hasCompletedSession)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DailyFocusStatImpl &&
            (identical(other.dayName, dayName) || other.dayName == dayName) &&
            (identical(other.focusMinutes, focusMinutes) ||
                other.focusMinutes == focusMinutes) &&
            (identical(other.isToday, isToday) || other.isToday == isToday) &&
            (identical(other.hasCompletedSession, hasCompletedSession) ||
                other.hasCompletedSession == hasCompletedSession));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    dayName,
    focusMinutes,
    isToday,
    hasCompletedSession,
  );

  /// Create a copy of DailyFocusStat
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DailyFocusStatImplCopyWith<_$DailyFocusStatImpl> get copyWith =>
      __$$DailyFocusStatImplCopyWithImpl<_$DailyFocusStatImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$DailyFocusStatImplToJson(this);
  }
}

abstract class _DailyFocusStat implements DailyFocusStat {
  const factory _DailyFocusStat({
    required final String dayName,
    required final int focusMinutes,
    final bool isToday,
    final bool hasCompletedSession,
  }) = _$DailyFocusStatImpl;

  factory _DailyFocusStat.fromJson(Map<String, dynamic> json) =
      _$DailyFocusStatImpl.fromJson;

  @override
  String get dayName; // Mon, Tue, etc.
  @override
  int get focusMinutes;
  @override
  bool get isToday;
  @override
  bool get hasCompletedSession;

  /// Create a copy of DailyFocusStat
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DailyFocusStatImplCopyWith<_$DailyFocusStatImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SessionStats _$SessionStatsFromJson(Map<String, dynamic> json) {
  return _SessionStats.fromJson(json);
}

/// @nodoc
mixin _$SessionStats {
  int get weeklyTotalMinutes => throw _privateConstructorUsedError;
  List<DailyFocusStat> get weeklyBreakdown =>
      throw _privateConstructorUsedError;
  List<AchievementBadge> get badges => throw _privateConstructorUsedError;
  int get streakDays => throw _privateConstructorUsedError;
  int get longestStreakDays => throw _privateConstructorUsedError;
  int get consistencyBreaks => throw _privateConstructorUsedError;
  int get pomodoroSessionsCompleted => throw _privateConstructorUsedError;
  int get dailyGoalMinutes => throw _privateConstructorUsedError;
  int get todayFocusMinutes => throw _privateConstructorUsedError;
  bool get dailyGoalAchieved => throw _privateConstructorUsedError;

  /// Serializes this SessionStats to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SessionStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SessionStatsCopyWith<SessionStats> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SessionStatsCopyWith<$Res> {
  factory $SessionStatsCopyWith(
    SessionStats value,
    $Res Function(SessionStats) then,
  ) = _$SessionStatsCopyWithImpl<$Res, SessionStats>;
  @useResult
  $Res call({
    int weeklyTotalMinutes,
    List<DailyFocusStat> weeklyBreakdown,
    List<AchievementBadge> badges,
    int streakDays,
    int longestStreakDays,
    int consistencyBreaks,
    int pomodoroSessionsCompleted,
    int dailyGoalMinutes,
    int todayFocusMinutes,
    bool dailyGoalAchieved,
  });
}

/// @nodoc
class _$SessionStatsCopyWithImpl<$Res, $Val extends SessionStats>
    implements $SessionStatsCopyWith<$Res> {
  _$SessionStatsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SessionStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? weeklyTotalMinutes = null,
    Object? weeklyBreakdown = null,
    Object? badges = null,
    Object? streakDays = null,
    Object? longestStreakDays = null,
    Object? consistencyBreaks = null,
    Object? pomodoroSessionsCompleted = null,
    Object? dailyGoalMinutes = null,
    Object? todayFocusMinutes = null,
    Object? dailyGoalAchieved = null,
  }) {
    return _then(
      _value.copyWith(
            weeklyTotalMinutes: null == weeklyTotalMinutes
                ? _value.weeklyTotalMinutes
                : weeklyTotalMinutes // ignore: cast_nullable_to_non_nullable
                      as int,
            weeklyBreakdown: null == weeklyBreakdown
                ? _value.weeklyBreakdown
                : weeklyBreakdown // ignore: cast_nullable_to_non_nullable
                      as List<DailyFocusStat>,
            badges: null == badges
                ? _value.badges
                : badges // ignore: cast_nullable_to_non_nullable
                      as List<AchievementBadge>,
            streakDays: null == streakDays
                ? _value.streakDays
                : streakDays // ignore: cast_nullable_to_non_nullable
                      as int,
            longestStreakDays: null == longestStreakDays
                ? _value.longestStreakDays
                : longestStreakDays // ignore: cast_nullable_to_non_nullable
                      as int,
            consistencyBreaks: null == consistencyBreaks
                ? _value.consistencyBreaks
                : consistencyBreaks // ignore: cast_nullable_to_non_nullable
                      as int,
            pomodoroSessionsCompleted: null == pomodoroSessionsCompleted
                ? _value.pomodoroSessionsCompleted
                : pomodoroSessionsCompleted // ignore: cast_nullable_to_non_nullable
                      as int,
            dailyGoalMinutes: null == dailyGoalMinutes
                ? _value.dailyGoalMinutes
                : dailyGoalMinutes // ignore: cast_nullable_to_non_nullable
                      as int,
            todayFocusMinutes: null == todayFocusMinutes
                ? _value.todayFocusMinutes
                : todayFocusMinutes // ignore: cast_nullable_to_non_nullable
                      as int,
            dailyGoalAchieved: null == dailyGoalAchieved
                ? _value.dailyGoalAchieved
                : dailyGoalAchieved // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SessionStatsImplCopyWith<$Res>
    implements $SessionStatsCopyWith<$Res> {
  factory _$$SessionStatsImplCopyWith(
    _$SessionStatsImpl value,
    $Res Function(_$SessionStatsImpl) then,
  ) = __$$SessionStatsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int weeklyTotalMinutes,
    List<DailyFocusStat> weeklyBreakdown,
    List<AchievementBadge> badges,
    int streakDays,
    int longestStreakDays,
    int consistencyBreaks,
    int pomodoroSessionsCompleted,
    int dailyGoalMinutes,
    int todayFocusMinutes,
    bool dailyGoalAchieved,
  });
}

/// @nodoc
class __$$SessionStatsImplCopyWithImpl<$Res>
    extends _$SessionStatsCopyWithImpl<$Res, _$SessionStatsImpl>
    implements _$$SessionStatsImplCopyWith<$Res> {
  __$$SessionStatsImplCopyWithImpl(
    _$SessionStatsImpl _value,
    $Res Function(_$SessionStatsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SessionStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? weeklyTotalMinutes = null,
    Object? weeklyBreakdown = null,
    Object? badges = null,
    Object? streakDays = null,
    Object? longestStreakDays = null,
    Object? consistencyBreaks = null,
    Object? pomodoroSessionsCompleted = null,
    Object? dailyGoalMinutes = null,
    Object? todayFocusMinutes = null,
    Object? dailyGoalAchieved = null,
  }) {
    return _then(
      _$SessionStatsImpl(
        weeklyTotalMinutes: null == weeklyTotalMinutes
            ? _value.weeklyTotalMinutes
            : weeklyTotalMinutes // ignore: cast_nullable_to_non_nullable
                  as int,
        weeklyBreakdown: null == weeklyBreakdown
            ? _value._weeklyBreakdown
            : weeklyBreakdown // ignore: cast_nullable_to_non_nullable
                  as List<DailyFocusStat>,
        badges: null == badges
            ? _value._badges
            : badges // ignore: cast_nullable_to_non_nullable
                  as List<AchievementBadge>,
        streakDays: null == streakDays
            ? _value.streakDays
            : streakDays // ignore: cast_nullable_to_non_nullable
                  as int,
        longestStreakDays: null == longestStreakDays
            ? _value.longestStreakDays
            : longestStreakDays // ignore: cast_nullable_to_non_nullable
                  as int,
        consistencyBreaks: null == consistencyBreaks
            ? _value.consistencyBreaks
            : consistencyBreaks // ignore: cast_nullable_to_non_nullable
                  as int,
        pomodoroSessionsCompleted: null == pomodoroSessionsCompleted
            ? _value.pomodoroSessionsCompleted
            : pomodoroSessionsCompleted // ignore: cast_nullable_to_non_nullable
                  as int,
        dailyGoalMinutes: null == dailyGoalMinutes
            ? _value.dailyGoalMinutes
            : dailyGoalMinutes // ignore: cast_nullable_to_non_nullable
                  as int,
        todayFocusMinutes: null == todayFocusMinutes
            ? _value.todayFocusMinutes
            : todayFocusMinutes // ignore: cast_nullable_to_non_nullable
                  as int,
        dailyGoalAchieved: null == dailyGoalAchieved
            ? _value.dailyGoalAchieved
            : dailyGoalAchieved // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SessionStatsImpl implements _SessionStats {
  const _$SessionStatsImpl({
    required this.weeklyTotalMinutes,
    required final List<DailyFocusStat> weeklyBreakdown,
    required final List<AchievementBadge> badges,
    this.streakDays = 0,
    this.longestStreakDays = 0,
    this.consistencyBreaks = 0,
    this.pomodoroSessionsCompleted = 0,
    this.dailyGoalMinutes = 60,
    this.todayFocusMinutes = 0,
    this.dailyGoalAchieved = false,
  }) : _weeklyBreakdown = weeklyBreakdown,
       _badges = badges;

  factory _$SessionStatsImpl.fromJson(Map<String, dynamic> json) =>
      _$$SessionStatsImplFromJson(json);

  @override
  final int weeklyTotalMinutes;
  final List<DailyFocusStat> _weeklyBreakdown;
  @override
  List<DailyFocusStat> get weeklyBreakdown {
    if (_weeklyBreakdown is EqualUnmodifiableListView) return _weeklyBreakdown;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_weeklyBreakdown);
  }

  final List<AchievementBadge> _badges;
  @override
  List<AchievementBadge> get badges {
    if (_badges is EqualUnmodifiableListView) return _badges;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_badges);
  }

  @override
  @JsonKey()
  final int streakDays;
  @override
  @JsonKey()
  final int longestStreakDays;
  @override
  @JsonKey()
  final int consistencyBreaks;
  @override
  @JsonKey()
  final int pomodoroSessionsCompleted;
  @override
  @JsonKey()
  final int dailyGoalMinutes;
  @override
  @JsonKey()
  final int todayFocusMinutes;
  @override
  @JsonKey()
  final bool dailyGoalAchieved;

  @override
  String toString() {
    return 'SessionStats(weeklyTotalMinutes: $weeklyTotalMinutes, weeklyBreakdown: $weeklyBreakdown, badges: $badges, streakDays: $streakDays, longestStreakDays: $longestStreakDays, consistencyBreaks: $consistencyBreaks, pomodoroSessionsCompleted: $pomodoroSessionsCompleted, dailyGoalMinutes: $dailyGoalMinutes, todayFocusMinutes: $todayFocusMinutes, dailyGoalAchieved: $dailyGoalAchieved)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SessionStatsImpl &&
            (identical(other.weeklyTotalMinutes, weeklyTotalMinutes) ||
                other.weeklyTotalMinutes == weeklyTotalMinutes) &&
            const DeepCollectionEquality().equals(
              other._weeklyBreakdown,
              _weeklyBreakdown,
            ) &&
            const DeepCollectionEquality().equals(other._badges, _badges) &&
            (identical(other.streakDays, streakDays) ||
                other.streakDays == streakDays) &&
            (identical(other.longestStreakDays, longestStreakDays) ||
                other.longestStreakDays == longestStreakDays) &&
            (identical(other.consistencyBreaks, consistencyBreaks) ||
                other.consistencyBreaks == consistencyBreaks) &&
            (identical(
                  other.pomodoroSessionsCompleted,
                  pomodoroSessionsCompleted,
                ) ||
                other.pomodoroSessionsCompleted == pomodoroSessionsCompleted) &&
            (identical(other.dailyGoalMinutes, dailyGoalMinutes) ||
                other.dailyGoalMinutes == dailyGoalMinutes) &&
            (identical(other.todayFocusMinutes, todayFocusMinutes) ||
                other.todayFocusMinutes == todayFocusMinutes) &&
            (identical(other.dailyGoalAchieved, dailyGoalAchieved) ||
                other.dailyGoalAchieved == dailyGoalAchieved));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    weeklyTotalMinutes,
    const DeepCollectionEquality().hash(_weeklyBreakdown),
    const DeepCollectionEquality().hash(_badges),
    streakDays,
    longestStreakDays,
    consistencyBreaks,
    pomodoroSessionsCompleted,
    dailyGoalMinutes,
    todayFocusMinutes,
    dailyGoalAchieved,
  );

  /// Create a copy of SessionStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SessionStatsImplCopyWith<_$SessionStatsImpl> get copyWith =>
      __$$SessionStatsImplCopyWithImpl<_$SessionStatsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SessionStatsImplToJson(this);
  }
}

abstract class _SessionStats implements SessionStats {
  const factory _SessionStats({
    required final int weeklyTotalMinutes,
    required final List<DailyFocusStat> weeklyBreakdown,
    required final List<AchievementBadge> badges,
    final int streakDays,
    final int longestStreakDays,
    final int consistencyBreaks,
    final int pomodoroSessionsCompleted,
    final int dailyGoalMinutes,
    final int todayFocusMinutes,
    final bool dailyGoalAchieved,
  }) = _$SessionStatsImpl;

  factory _SessionStats.fromJson(Map<String, dynamic> json) =
      _$SessionStatsImpl.fromJson;

  @override
  int get weeklyTotalMinutes;
  @override
  List<DailyFocusStat> get weeklyBreakdown;
  @override
  List<AchievementBadge> get badges;
  @override
  int get streakDays;
  @override
  int get longestStreakDays;
  @override
  int get consistencyBreaks;
  @override
  int get pomodoroSessionsCompleted;
  @override
  int get dailyGoalMinutes;
  @override
  int get todayFocusMinutes;
  @override
  bool get dailyGoalAchieved;

  /// Create a copy of SessionStats
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SessionStatsImplCopyWith<_$SessionStatsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
