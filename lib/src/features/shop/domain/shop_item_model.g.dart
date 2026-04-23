// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shop_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ShopItem _$ShopItemFromJson(Map<String, dynamic> json) => _ShopItem(
  id: json['id'] as String,
  name: json['name'] as String,
  icon: json['icon'] as String,
  price: (json['price'] as num).toInt(),
  currency: json['currency'] as String,
  owned: json['owned'] as bool? ?? false,
  rarity: json['rarity'] as String? ?? 'common',
  type: json['type'] as String,
  description: json['description'] as String?,
);

Map<String, dynamic> _$ShopItemToJson(_ShopItem instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'icon': instance.icon,
  'price': instance.price,
  'currency': instance.currency,
  'owned': instance.owned,
  'rarity': instance.rarity,
  'type': instance.type,
  'description': instance.description,
};
