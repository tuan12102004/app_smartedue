// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_slider_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ItemSliderModel _$ItemSliderModelFromJson(Map<String, dynamic> json) =>
    _ItemSliderModel(
      id: toIntFromDynamic(json['id']),
      title: json['title'] as String?,
      link: json['link'] as String?,
      position: toIntFromDynamic(json['position']),
      image: json['image'] as String?,
      mobileImage: json['mobile_image'] as String?,
    );

Map<String, dynamic> _$ItemSliderModelToJson(_ItemSliderModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'link': instance.link,
      'position': instance.position,
      'image': instance.image,
      'mobile_image': instance.mobileImage,
    };
