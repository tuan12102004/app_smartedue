// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_detail_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrderDetailModel _$OrderDetailModelFromJson(Map<String, dynamic> json) =>
    _OrderDetailModel(
      id: (json['id'] as num?)?.toInt(),
      productId: (json['product_id'] as num?)?.toInt(),
      name: json['name'] as String?,
      price: (json['price'] as num?)?.toInt(),
      image: json['image'] as String?,
      qty: (json['qty'] as num?)?.toInt(),
      desc: json['desc'] as String?,
      commissionType: json['commission_type'] == null
          ? null
          : CommissionTypeModel.fromJson(
              json['commission_type'] as Map<String, dynamic>,
            ),
      commissionValue: (json['commission_value'] as num?)?.toInt(),
      commissionAmount: (json['commission_amount'] as num?)?.toInt(),
      attributeVariations: (json['attribute_variations'] as List<dynamic>?)
          ?.map(
            (e) => AttributeVariationModel.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    );

Map<String, dynamic> _$OrderDetailModelToJson(_OrderDetailModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'product_id': instance.productId,
      'name': instance.name,
      'price': instance.price,
      'image': instance.image,
      'qty': instance.qty,
      'desc': instance.desc,
      'commission_type': instance.commissionType,
      'commission_value': instance.commissionValue,
      'commission_amount': instance.commissionAmount,
      'attribute_variations': instance.attributeVariations,
    };
