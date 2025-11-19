import 'package:app_smartedu_3220/core/utils/converter.dart';
import 'package:app_smartedu_3220/features/account/domain/entities/profile/bank_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'bank_model.freezed.dart';
part 'bank_model.g.dart';

@freezed
sealed class BankModel with _$BankModel {
  factory BankModel({
    @JsonKey(fromJson: toIntFromDynamic) required int? id,
    required String? code,
    required String? name,
    required String? bin,
    required String? shortName,
    required String? logo,
    @JsonKey(fromJson: toIntFromDynamic) required int? transferSupported,
    @JsonKey(fromJson: toIntFromDynamic) required int? lookupSupported,
    @JsonKey(fromJson: toIntFromDynamic) required int? support,
    @JsonKey(fromJson: toIntFromDynamic) required int? isTransfer,
    required String? swiftCode,
  }) = _BankModel;

  factory BankModel.fromJson(Map<String, dynamic> json) =>
      _$BankModelFromJson(json);
}

extension BankModelX on BankModel {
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
