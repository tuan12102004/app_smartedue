// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'variation_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VariationModel _$VariationModelFromJson(Map<String, dynamic> json) =>
    _VariationModel(
      id: toIntFromDynamic(json['id']),
      promotionPrice: toDoubleFromDynamic(json['promotion_price']),
      image: json['image'] as String?,
      commissionType: json['commission_type'] == null
          ? null
          : CommissionTypeModel.fromJson(
              json['commission_type'] as Map<String, dynamic>,
            ),
      commissionValue: toDoubleFromDynamic(json['commission_value']),
      attributeVariations: (json['attribute_variations'] as List<dynamic>)
          .map(
            (e) => AttributeVariationModel.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    );

Map<String, dynamic> _$VariationModelToJson(_VariationModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'promotion_price': instance.promotionPrice,
      'image': instance.image,
      'commission_type': instance.commissionType,
      'commission_value': instance.commissionValue,
      'attribute_variations': instance.attributeVariations,
    };
