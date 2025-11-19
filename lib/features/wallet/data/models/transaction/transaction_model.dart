import 'package:app_smartedu_3220/features/wallet/data/models/beneficiary_bank/beneficiary_bank_model.dart';
import 'package:app_smartedu_3220/features/wallet/domain/entities/transaction_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'transaction_model.freezed.dart';
part 'transaction_model.g.dart';

@freezed
sealed class TransactionModel with _$TransactionModel {
  factory TransactionModel({
    required int? id,
    required String? type,
    required double? amount,
    required String? code,
    required String? createdAt,
    required String? transferredAt,
    required String? status,
    required double? currentBalance,
    required BeneficiaryBankModel? bank,
  }) = _TransactionModel;

  factory TransactionModel.fromJson(Map<String, dynamic> json) =>
      _$TransactionModelFromJson(json);
}

extension TransactionModelX on TransactionModel {
  TransactionEntity get toEntity => TransactionEntity(
    id: id,
    type: type,
    amount: amount,
    code: code,
    createdAt: createdAt,
    transferredAt: transferredAt,
    status: status,
    currentBalance: currentBalance,
    bank: bank?.toEntity,
  );
}
