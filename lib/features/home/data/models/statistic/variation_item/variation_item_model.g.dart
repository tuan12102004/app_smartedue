// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'variation_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VariationItemModel _$VariationItemModelFromJson(Map<String, dynamic> json) =>
    _VariationItemModel(
      variationId: toIntFromDynamic(json['variation_id']),
      variationName: json['variation_name'] as String?,
      totalOrders: toIntFromDynamic(json['total_orders']),
      totalAmount: toIntFromDynamic(json['total_amount']),
    );

Map<String, dynamic> _$VariationItemModelToJson(_VariationItemModel instance) =>
    <String, dynamic>{
      'variation_id': instance.variationId,
      'variation_name': instance.variationName,
      'total_orders': instance.totalOrders,
      'total_amount': instance.totalAmount,
    };
