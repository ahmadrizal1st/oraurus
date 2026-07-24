// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'blocked_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

BlockedItem _$BlockedItemFromJson(Map<String, dynamic> json) {
  return _BlockedItem.fromJson(json);
}

/// @nodoc
mixin _$BlockedItem {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get packageOrDomain => throw _privateConstructorUsedError;
  bool get isApp =>
      throw _privateConstructorUsedError; // true for app, false for website
  bool get isEnabled => throw _privateConstructorUsedError;
  String? get category => throw _privateConstructorUsedError;
  String? get iconAsset => throw _privateConstructorUsedError;

  /// Serializes this BlockedItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BlockedItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BlockedItemCopyWith<BlockedItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BlockedItemCopyWith<$Res> {
  factory $BlockedItemCopyWith(
    BlockedItem value,
    $Res Function(BlockedItem) then,
  ) = _$BlockedItemCopyWithImpl<$Res, BlockedItem>;
  @useResult
  $Res call({
    String id,
    String name,
    String packageOrDomain,
    bool isApp,
    bool isEnabled,
    String? category,
    String? iconAsset,
  });
}

/// @nodoc
class _$BlockedItemCopyWithImpl<$Res, $Val extends BlockedItem>
    implements $BlockedItemCopyWith<$Res> {
  _$BlockedItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BlockedItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? packageOrDomain = null,
    Object? isApp = null,
    Object? isEnabled = null,
    Object? category = freezed,
    Object? iconAsset = freezed,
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
            packageOrDomain: null == packageOrDomain
                ? _value.packageOrDomain
                : packageOrDomain // ignore: cast_nullable_to_non_nullable
                      as String,
            isApp: null == isApp
                ? _value.isApp
                : isApp // ignore: cast_nullable_to_non_nullable
                      as bool,
            isEnabled: null == isEnabled
                ? _value.isEnabled
                : isEnabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            category: freezed == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as String?,
            iconAsset: freezed == iconAsset
                ? _value.iconAsset
                : iconAsset // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$BlockedItemImplCopyWith<$Res>
    implements $BlockedItemCopyWith<$Res> {
  factory _$$BlockedItemImplCopyWith(
    _$BlockedItemImpl value,
    $Res Function(_$BlockedItemImpl) then,
  ) = __$$BlockedItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String packageOrDomain,
    bool isApp,
    bool isEnabled,
    String? category,
    String? iconAsset,
  });
}

/// @nodoc
class __$$BlockedItemImplCopyWithImpl<$Res>
    extends _$BlockedItemCopyWithImpl<$Res, _$BlockedItemImpl>
    implements _$$BlockedItemImplCopyWith<$Res> {
  __$$BlockedItemImplCopyWithImpl(
    _$BlockedItemImpl _value,
    $Res Function(_$BlockedItemImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BlockedItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? packageOrDomain = null,
    Object? isApp = null,
    Object? isEnabled = null,
    Object? category = freezed,
    Object? iconAsset = freezed,
  }) {
    return _then(
      _$BlockedItemImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        packageOrDomain: null == packageOrDomain
            ? _value.packageOrDomain
            : packageOrDomain // ignore: cast_nullable_to_non_nullable
                  as String,
        isApp: null == isApp
            ? _value.isApp
            : isApp // ignore: cast_nullable_to_non_nullable
                  as bool,
        isEnabled: null == isEnabled
            ? _value.isEnabled
            : isEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        category: freezed == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String?,
        iconAsset: freezed == iconAsset
            ? _value.iconAsset
            : iconAsset // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BlockedItemImpl implements _BlockedItem {
  const _$BlockedItemImpl({
    required this.id,
    required this.name,
    required this.packageOrDomain,
    required this.isApp,
    this.isEnabled = true,
    this.category,
    this.iconAsset,
  });

  factory _$BlockedItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$BlockedItemImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String packageOrDomain;
  @override
  final bool isApp;
  // true for app, false for website
  @override
  @JsonKey()
  final bool isEnabled;
  @override
  final String? category;
  @override
  final String? iconAsset;

  @override
  String toString() {
    return 'BlockedItem(id: $id, name: $name, packageOrDomain: $packageOrDomain, isApp: $isApp, isEnabled: $isEnabled, category: $category, iconAsset: $iconAsset)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BlockedItemImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.packageOrDomain, packageOrDomain) ||
                other.packageOrDomain == packageOrDomain) &&
            (identical(other.isApp, isApp) || other.isApp == isApp) &&
            (identical(other.isEnabled, isEnabled) ||
                other.isEnabled == isEnabled) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.iconAsset, iconAsset) ||
                other.iconAsset == iconAsset));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    packageOrDomain,
    isApp,
    isEnabled,
    category,
    iconAsset,
  );

  /// Create a copy of BlockedItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BlockedItemImplCopyWith<_$BlockedItemImpl> get copyWith =>
      __$$BlockedItemImplCopyWithImpl<_$BlockedItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BlockedItemImplToJson(this);
  }
}

abstract class _BlockedItem implements BlockedItem {
  const factory _BlockedItem({
    required final String id,
    required final String name,
    required final String packageOrDomain,
    required final bool isApp,
    final bool isEnabled,
    final String? category,
    final String? iconAsset,
  }) = _$BlockedItemImpl;

  factory _BlockedItem.fromJson(Map<String, dynamic> json) =
      _$BlockedItemImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get packageOrDomain;
  @override
  bool get isApp; // true for app, false for website
  @override
  bool get isEnabled;
  @override
  String? get category;
  @override
  String? get iconAsset;

  /// Create a copy of BlockedItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BlockedItemImplCopyWith<_$BlockedItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
