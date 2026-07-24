// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'blocked_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BlockedItemImpl _$$BlockedItemImplFromJson(Map<String, dynamic> json) =>
    _$BlockedItemImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      packageOrDomain: json['packageOrDomain'] as String,
      isApp: json['isApp'] as bool,
      isEnabled: json['isEnabled'] as bool? ?? true,
      category: json['category'] as String?,
      iconAsset: json['iconAsset'] as String?,
    );

Map<String, dynamic> _$$BlockedItemImplToJson(_$BlockedItemImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'packageOrDomain': instance.packageOrDomain,
      'isApp': instance.isApp,
      'isEnabled': instance.isEnabled,
      'category': instance.category,
      'iconAsset': instance.iconAsset,
    };
