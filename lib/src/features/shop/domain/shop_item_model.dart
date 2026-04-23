import 'package:freezed_annotation/freezed_annotation.dart';

part 'shop_item_model.freezed.dart';
part 'shop_item_model.g.dart';

@freezed
abstract class ShopItem with _$ShopItem {
  const factory ShopItem({
    required String id,
    required String name,
    required String icon,
    required int price,
    required String currency,
    @Default(false) bool owned,
    @Default('common') String rarity,
    required String type,
    String? description,
  }) = _ShopItem;

  factory ShopItem.fromJson(Map<String, dynamic> json) =>
      _$ShopItemFromJson(json);
}
