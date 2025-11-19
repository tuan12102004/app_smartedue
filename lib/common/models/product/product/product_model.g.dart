// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductModel _$ProductModelFromJson(Map<String, dynamic> json) =>
    _ProductModel(
      id: toIntFromDynamic(json['id']),
      code: json['code'] as String?,
      name: json['name'] as String?,
      avatar: json['avatar'] as String?,
      desc: json['desc'] as String?,
      catalogs: (json['catalogs'] as List<dynamic>?)
          ?.map((e) => CatalogModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      attributes: (json['attributes'] as List<dynamic>?)
          ?.map((e) => AttributeModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      variations: (json['variations'] as List<dynamic>?)
          ?.map((e) => VariationModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      images: (json['images'] as List<dynamic>?)
          ?.map((e) => ImageModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      createdAt: toDateTimeFromDynamic(json['created_at']),
    );

Map<String, dynamic> _$ProductModelToJson(_ProductModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'name': instance.name,
      'avatar': instance.avatar,
      'desc': instance.desc,
      'catalogs': instance.catalogs,
      'attributes': instance.attributes,
      'variations': instance.variations,
      'images': instance.images,
      'created_at': instance.createdAt?.toIso8601String(),
    };
