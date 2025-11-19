// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'balance_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BalanceModel _$BalanceModelFromJson(Map<String, dynamic> json) =>
    _BalanceModel(
      walletVnd: (json['wallet_vnd'] as num?)?.toDouble(),
      walletPoint: (json['wallet_point'] as num?)?.toDouble(),
      commissionPending: (json['commission_pending'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$BalanceModelToJson(_BalanceModel instance) =>
    <String, dynamic>{
      'wallet_vnd': instance.walletVnd,
      'wallet_point': instance.walletPoint,
      'commission_pending': instance.commissionPending,
    };
