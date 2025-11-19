// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_info_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CustomerInfoModel _$CustomerInfoModelFromJson(Map<String, dynamic> json) =>
    _CustomerInfoModel(
      name: json['name'] as String?,
      phone: json['phone'] as String?,
      province: json['province'] == null
          ? null
          : IdNameModel.fromJson(json['province'] as Map<String, dynamic>),
      ward: json['ward'] == null
          ? null
          : IdNameModel.fromJson(json['ward'] as Map<String, dynamic>),
      address: json['address'] as String?,
      school: json['school'] == null
          ? null
          : IdNameModel.fromJson(json['school'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CustomerInfoModelToJson(_CustomerInfoModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'phone': instance.phone,
      'province': instance.province,
      'ward': instance.ward,
      'address': instance.address,
      'school': instance.school,
    };
