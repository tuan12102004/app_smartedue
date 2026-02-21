// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'setting_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SettingModel _$SettingModelFromJson(Map<String, dynamic> json) =>
    _SettingModel(
      id: (json['id'] as num?)?.toInt(),
      key: json['setting_key'] as String?,
      name: json['setting_name'] as String?,
      value: json['plain_value'] as String?,
      desc: json['desc'] as String?,
    );

Map<String, dynamic> _$SettingModelToJson(_SettingModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'setting_key': instance.key,
      'setting_name': instance.name,
      'plain_value': instance.value,
      'desc': instance.desc,
    };
