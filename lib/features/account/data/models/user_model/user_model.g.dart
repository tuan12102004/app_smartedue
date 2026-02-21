// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserModel _$UserModelFromJson(Map<String, dynamic> json) => _UserModel(
  id: (json['id'] as num?)?.toInt(),
  fullname: json['fullname'] as String?,
  phone: json['phone'] as String?,
  email: json['email'] as String?,
  gender: (json['gender'] as num?)?.toInt(),
  birthday: json['birthday'] as String?,
  avatar: json['avatar'] as String?,
  status: (json['status'] as num?)?.toInt(),
  address: json['address'] as String?,
  createdAt: json['created_at'] as String?,
  ward: json['ward'] as String?,
  province: json['province'] as String?,
  bank: json['bank'] == null
      ? null
      : BankModel.fromJson(json['bank'] as Map<String, dynamic>),
  bankAccountName: json['bank_account_name'] as String?,
  bankAccountNumber: json['bank_account_number'] as String?,
);

Map<String, dynamic> _$UserModelToJson(_UserModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'fullname': instance.fullname,
      'phone': instance.phone,
      'email': instance.email,
      'gender': instance.gender,
      'birthday': instance.birthday,
      'avatar': instance.avatar,
      'status': instance.status,
      'address': instance.address,
      'created_at': instance.createdAt,
      'ward': instance.ward,
      'province': instance.province,
      'bank': instance.bank,
      'bank_account_name': instance.bankAccountName,
      'bank_account_number': instance.bankAccountNumber,
    };
