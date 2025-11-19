// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'slider_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SliderModel _$SliderModelFromJson(Map<String, dynamic> json) => _SliderModel(
  id: toIntFromDynamic(json['id']),
  name: json['name'] as String?,
  desc: json['desc'] as String?,
  plainKey: json['plain_key'] as String?,
  items: (json['items'] as List<dynamic>)
      .map((e) => ItemSliderModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$SliderModelToJson(_SliderModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'desc': instance.desc,
      'plain_key': instance.plainKey,
      'items': instance.items,
    };
