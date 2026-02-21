import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../account/data/models/bank_model/bank_model.dart';
import '../../domain/entities/transaction_entity.dart';


part 'transaction_model.freezed.dart';
part 'transaction_model.g.dart';

@freezed
sealed class TransactionModel with _$TransactionModel {
  const factory TransactionModel({
    int? id,
    String? type,
    int? amount,
    String? code,
    @JsonKey(name: 'created_at') String? createdAt,
    @JsonKey(name: 'transferred_at') String? transferredAt,
    String? status,
    @JsonKey(name: 'current_balance') int? currentBalance,
    BankModel? bank,
  }) = _TransactionModel;

  factory TransactionModel.fromJson(Map<String, dynamic> json) =>
      _$TransactionModelFromJson(json);
}
extension TransactionModelExt on TransactionModel {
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
