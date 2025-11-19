// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TransactionModel _$TransactionModelFromJson(Map<String, dynamic> json) =>
    _TransactionModel(
      id: (json['id'] as num?)?.toInt(),
      type: json['type'] as String?,
      amount: (json['amount'] as num?)?.toDouble(),
      code: json['code'] as String?,
      createdAt: json['created_at'] as String?,
      transferredAt: json['transferred_at'] as String?,
      status: json['status'] as String?,
      currentBalance: (json['current_balance'] as num?)?.toDouble(),
      bank: json['bank'] == null
          ? null
          : BeneficiaryBankModel.fromJson(json['bank'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TransactionModelToJson(_TransactionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'amount': instance.amount,
      'code': instance.code,
      'created_at': instance.createdAt,
      'transferred_at': instance.transferredAt,
      'status': instance.status,
      'current_balance': instance.currentBalance,
      'bank': instance.bank,
    };
