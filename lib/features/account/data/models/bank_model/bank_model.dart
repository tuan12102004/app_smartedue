import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/entities/bank_entity.dart';

part 'bank_model.freezed.dart';
part 'bank_model.g.dart';

@freezed
sealed class BankModel with _$BankModel {
  const factory BankModel({
    int? id,
    String? code,
    String? name,
    String? bin,
    String? shortName,
    String? logo,
    @JsonKey(name: 'transfer_supported') int? transferSupported,
    @JsonKey(name: 'lookup_supported') int? lookupSupported,
    int? support,
    @JsonKey(name: 'is_transfer') int? isTransfer,
    @JsonKey(name: 'swift_code') String? swiftCode,
  }) = _BankModel;

  factory BankModel.fromJson(Map<String, dynamic> json) =>
      _$BankModelFromJson(json);
}

extension BankModelExt on BankModel {
  BankEntity get toEntity => BankEntity(
    id: id,
    code: code,
    name: name,
    bin: bin,
    shortName: shortName,
    logo: logo,
    transferSupported: transferSupported,
    lookupSupported: lookupSupported,
    support: support,
    isTransfer: isTransfer,
    swiftCode: swiftCode,
  );
}
