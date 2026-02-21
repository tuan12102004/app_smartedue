// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attribute_variation_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AttributeVariationModel _$AttributeVariationModelFromJson(
  Map<String, dynamic> json,
) => _AttributeVariationModel(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String?,
  attributeId: (json['attribute_id'] as num?)?.toInt(),
);

Map<String, dynamic> _$AttributeVariationModelToJson(
  _AttributeVariationModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'attribute_id': instance.attributeId,
};
