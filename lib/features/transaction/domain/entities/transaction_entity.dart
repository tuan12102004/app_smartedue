import '../../../account/domain/entities/bank_entity.dart';

class TransactionEntity {
  final int? id;
  final String? type;
  final int? amount;
  final String? code;
  final String? createdAt;
  final String? transferredAt;
  final String? status;
  final int? currentBalance;
  final BankEntity? bank;

  TransactionEntity({
    this.id,
    this.type,
    this.amount,
    this.code,
    this.createdAt,
    this.transferredAt,
    this.status,
    this.currentBalance,
    this.bank,
  });

  TransactionEntity copyWith({
    int? id,
    String? type,
    int? amount,
    String? code,
    String? createdAt,
    String? transferredAt,
    String? status,
    int? currentBalance,
    BankEntity? bank,
  }) {
    return TransactionEntity(
      id: id ?? this.id,
      type: type ?? this.type,
      amount: amount ?? this.amount,
      code: code ?? this.code,
      createdAt: createdAt ?? this.createdAt,
      transferredAt: transferredAt ?? this.transferredAt,
      status: status ?? this.status,
      currentBalance: currentBalance ?? this.currentBalance,
      bank: bank ?? this.bank,
    );
  }
}
