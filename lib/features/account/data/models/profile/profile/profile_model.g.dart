// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProfileModel _$ProfileModelFromJson(Map<String, dynamic> json) =>
    _ProfileModel(
      id: toIntFromDynamic(json['id']),
      fullname: json['fullname'] as String?,
      phone: json['phone'] as String?,
      email: json['email'] as String?,
      gender: toIntFromDynamic(json['gender']),
      birthday: toDateTimeFromDynamic(json['birthday']),
      avatar: json['avatar'] as String?,
      status: toIntFromDynamic(json['status']),
      address: json['address'] as String?,
      createdAt: toDateTimeFromDynamic(json['created_at']),
      ward: json['ward'] as String?,
      province: json['province'] as String?,
      bank: json['bank'] == null
          ? null
          : BankModel.fromJson(json['bank'] as Map<String, dynamic>),
      bankAccountName: json['bank_account_name'] as String?,
      bankAccountNumber: json['bank_account_number'] as String?,
    );

Map<String, dynamic> _$ProfileModelToJson(_ProfileModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'fullname': instance.fullname,
      'phone': instance.phone,
      'email': instance.email,
      'gender': instance.gender,
      'birthday': instance.birthday?.toIso8601String(),
      'avatar': instance.avatar,
      'status': instance.status,
      'address': instance.address,
      'created_at': instance.createdAt?.toIso8601String(),
      'ward': instance.ward,
      'province': instance.province,
      'bank': instance.bank,
      'bank_account_name': instance.bankAccountName,
      'bank_account_number': instance.bankAccountNumber,
    };
