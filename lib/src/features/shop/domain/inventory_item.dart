import 'package:freezed_annotation/freezed_annotation.dart';

part 'inventory_item.freezed.dart';
part 'inventory_item.g.dart';

/// An item owned by the user.
///
/// Firestore path: `/users/{uid}/inventory/{itemId}`
@freezed
abstract class InventoryItem with _$InventoryItem {
  const factory InventoryItem({
    /// Reference to shop catalog id.
    required String itemId,

    required DateTime purchasedAt,

    /// Whether this item is currently equipped (skins/effects).
    @Default(false) bool equipped,
  }) = _InventoryItem;

  factory InventoryItem.fromJson(Map<String, dynamic> json) =>
      _$InventoryItemFromJson(json);
}
