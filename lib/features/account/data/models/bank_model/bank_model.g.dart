// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bank_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BankModel _$BankModelFromJson(Map<String, dynamic> json) => _BankModel(
  id: (json['id'] as num?)?.toInt(),
  code: json['code'] as String?,
  name: json['name'] as String?,
  bin: json['bin'] as String?,
  shortName: json['short_name'] as String?,
  logo: json['logo'] as String?,
  transferSupported: (json['transfer_supported'] as num?)?.toInt(),
  lookupSupported: (json['lookup_supported'] as num?)?.toInt(),
  support: (json['support'] as num?)?.toInt(),
  isTransfer: (json['is_transfer'] as num?)?.toInt(),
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
