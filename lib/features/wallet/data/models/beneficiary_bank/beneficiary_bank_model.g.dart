// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'beneficiary_bank_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BeneficiaryBankModel _$BeneficiaryBankModelFromJson(
  Map<String, dynamic> json,
) => _BeneficiaryBankModel(
  bankId: (json['bank_id'] as num?)?.toInt(),
  bankName: json['bank_name'] as String?,
  bankAccountNumber: json['bank_account_number'] as String?,
);

Map<String, dynamic> _$BeneficiaryBankModelToJson(
  _BeneficiaryBankModel instance,
) => <String, dynamic>{
  'bank_id': instance.bankId,
  'bank_name': instance.bankName,
  'bank_account_number': instance.bankAccountNumber,
};
