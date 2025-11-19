// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bank_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BankModel _$BankModelFromJson(Map<String, dynamic> json) => _BankModel(
  id: toIntFromDynamic(json['id']),
  code: json['code'] as String?,
  name: json['name'] as String?,
  bin: json['bin'] as String?,
  shortName: json['short_name'] as String?,
  logo: json['logo'] as String?,
  transferSupported: toIntFromDynamic(json['transfer_supported']),
  lookupSupported: toIntFromDynamic(json['lookup_supported']),
  support: toIntFromDynamic(json['support']),
  isTransfer: toIntFromDynamic(json['is_transfer']),
  swiftCode: json['swift_code'] as String?,
);

Map<String, dynamic> _$BankModelToJson(_BankModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'name': instance.name,
      'bin': instance.bin,
      'short_name': instance.shortName,
      'logo': instance.logo,
      'transfer_supported': instance.transferSupported,
      'lookup_supported': instance.lookupSupported,
      'support': instance.support,
      'is_transfer': instance.isTransfer,
      'swift_code': instance.swiftCode,
    };
