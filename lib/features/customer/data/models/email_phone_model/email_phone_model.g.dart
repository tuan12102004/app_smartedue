// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'email_phone_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EmailPhoneModel _$EmailPhoneModelFromJson(Map<String, dynamic> json) =>
    _EmailPhoneModel(
      emailExists: json['email_exists'] as bool,
      phoneExists: json['phone_exists'] as bool,
    );

Map<String, dynamic> _$EmailPhoneModelToJson(_EmailPhoneModel instance) =>
    <String, dynamic>{
      'email_exists': instance.emailExists,
      'phone_exists': instance.phoneExists,
    };
