// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attribute_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AttributeModel _$AttributeModelFromJson(Map<String, dynamic> json) =>
    _AttributeModel(
      id: toIntFromDynamic(json['id']),
      name: json['name'] as String?,
      variations: (json['variations'] as List<dynamic>)
          .map(
            (e) => AttributeVariationModel.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    );

Map<String, dynamic> _$AttributeModelToJson(_AttributeModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'variations': instance.variations,
    };
