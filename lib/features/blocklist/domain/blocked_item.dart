import 'package:freezed_annotation/freezed_annotation.dart';

part 'blocked_item.freezed.dart';
part 'blocked_item.g.dart';

@freezed
class BlockedItem with _$BlockedItem {
  const factory BlockedItem({
    required String id,
    required String name,
    required String packageOrDomain,
    required bool isApp, // true for app, false for website
    @Default(true) bool isEnabled,
    String? category,
    String? iconAsset,
  }) = _BlockedItem;

  factory BlockedItem.fromJson(Map<String, dynamic> json) =>
      _$BlockedItemFromJson(json);
}
