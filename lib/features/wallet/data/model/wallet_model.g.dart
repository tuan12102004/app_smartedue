// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wallet_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WalletModel _$WalletModelFromJson(Map<String, dynamic> json) => _WalletModel(
  walletVnd: (json['wallet_vnd'] as num?)?.toInt(),
  walletPoint: (json['wallet_point'] as num?)?.toInt(),
  commissionPending: (json['commission_pending'] as num?)?.toInt(),
);

Map<String, dynamic> _$WalletModelToJson(_WalletModel instance) =>
    <String, dynamic>{
      'wallet_vnd': instance.walletVnd,
      'wallet_point': instance.walletPoint,
      'commission_pending': instance.commissionPending,
    };
