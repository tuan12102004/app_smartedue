import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/features/account/domain/entities/profile/bank_entity.dart';
import 'package:app_smartedu_3220/features/wallet/domain/entities/balance_entity.dart';
import 'package:app_smartedu_3220/features/wallet/domain/entities/transaction_entity.dart';
import 'package:dartz/dartz.dart';

abstract interface class WalletRepository {
  Future<Either<Failure, List<BankEntity>>> getAllBanks();

  Future<Either<Failure, BalanceEntity>> getBalance();

  Future<Either<Failure, List<TransactionEntity>>> getListTransactions({
    required int? page,
    required int? limit,
    required String? startDate,
    required String? endDate,
    required String? type,
  });

  Future<Either<Failure, bool>> requestWithdraw({
    required double amount,
    required int bankId,
    required String bankAccountNumber,
  });
}
