import 'package:app_smartedu_3220/features/wallet/domain/entities/beneficiary_bank_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'beneficiary_bank_model.freezed.dart';
part 'beneficiary_bank_model.g.dart';

@freezed
sealed class BeneficiaryBankModel with _$BeneficiaryBankModel {
  factory BeneficiaryBankModel({
    required int? bankId,
    required String? bankName,
    required String? bankAccountNumber,
  }) = _BeneficiaryBankModel;

  factory BeneficiaryBankModel.fromJson(Map<String, dynamic> json) =>
      _$BeneficiaryBankModelFromJson(json);
}

extension BeneficiaryBankModelX on BeneficiaryBankModel {
  BeneficiaryBankEntity get toEntity => BeneficiaryBankEntity(
    bankId: bankId,
    bankName: bankName,
    bankAccountNumber: bankAccountNumber,
  );
}
