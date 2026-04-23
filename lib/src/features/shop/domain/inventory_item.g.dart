// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InventoryItem _$InventoryItemFromJson(Map<String, dynamic> json) =>
    _InventoryItem(
      itemId: json['itemId'] as String,
      purchasedAt: DateTime.parse(json['purchasedAt'] as String),
      equipped: json['equipped'] as bool? ?? false,
    );

Map<String, dynamic> _$InventoryItemToJson(_InventoryItem instance) =>
    <String, dynamic>{
      'itemId': instance.itemId,
      'purchasedAt': instance.purchasedAt.toIso8601String(),
      'equipped': instance.equipped,
    };
