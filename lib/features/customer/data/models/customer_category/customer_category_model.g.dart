// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_category_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CustomerCategoryModel _$CustomerCategoryModelFromJson(
  Map<String, dynamic> json,
) => _CustomerCategoryModel(
  id: (json['id'] as num?)?.toInt(),
  code: json['code'] as String?,
  name: json['name'] as String?,
  description: json['description'] as String?,
);

Map<String, dynamic> _$CustomerCategoryModelToJson(
  _CustomerCategoryModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'code': instance.code,
  'name': instance.name,
  'description': instance.description,
};
