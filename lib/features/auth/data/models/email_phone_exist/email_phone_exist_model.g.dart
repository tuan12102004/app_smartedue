// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'email_phone_exist_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EmailPhoneExistModel _$EmailPhoneExistModelFromJson(
  Map<String, dynamic> json,
) => _EmailPhoneExistModel(
  emailExists: json['email_exists'] as bool,
  phoneExists: json['phone_exists'] as bool,
);

Map<String, dynamic> _$EmailPhoneExistModelToJson(
  _EmailPhoneExistModel instance,
) => <String, dynamic>{
  'email_exists': instance.emailExists,
  'phone_exists': instance.phoneExists,
};
