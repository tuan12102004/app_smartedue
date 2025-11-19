import 'package:app_smartedu_3220/features/wallet/domain/entities/beneficiary_bank_entity.dart';

class TransactionEntity {
  final int? id;
  final String? type;
  final double? amount;
  final String? code;
  final String? createdAt;
  final String? transferredAt;
  final String? status;
  final double? currentBalance;
  final BeneficiaryBankEntity? bank;

  TransactionEntity({
    required this.id,
    required this.type,
    required this.amount,
    required this.code,
    required this.createdAt,
    required this.transferredAt,
    required this.status,
    required this.currentBalance,
    required this.bank,
  });
}
