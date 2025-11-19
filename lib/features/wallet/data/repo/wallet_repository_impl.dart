import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/errors/server_exception.dart';
import 'package:app_smartedu_3220/features/account/data/models/profile/bank/bank_model.dart';
import 'package:app_smartedu_3220/features/account/domain/entities/profile/bank_entity.dart';
import 'package:app_smartedu_3220/features/wallet/data/datasource/wallet_remote_datasource.dart';
import 'package:app_smartedu_3220/features/wallet/data/models/balance/balance_model.dart';
import 'package:app_smartedu_3220/features/wallet/data/models/transaction/transaction_model.dart';
import 'package:app_smartedu_3220/features/wallet/domain/entities/balance_entity.dart';
import 'package:app_smartedu_3220/features/wallet/domain/entities/transaction_entity.dart';
import 'package:app_smartedu_3220/features/wallet/domain/repo/wallet_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: WalletRepository)
class WalletRepositoryImpl implements WalletRepository {
  final WalletRemoteDatasource walletRemoteDatasource;

  WalletRepositoryImpl({required this.walletRemoteDatasource});

  @override
  Future<Either<Failure, List<BankEntity>>> getAllBanks() async {
    try {
      final res = await walletRemoteDatasource.getAllBanks();
      return Right(res.map((item) => item.toEntity).toList());
    } on ServerException catch (e) {
      return Left(Failure(err: e.err, type: e.type));
    }
  }

  @override
  Future<Either<Failure, BalanceEntity>> getBalance() async {
    try {
      final res = await walletRemoteDatasource.getBalance();
      return Right(res.toEntity);
    } on ServerException catch (e) {
      return Left(Failure(err: e.err, type: e.type));
    }
  }

  @override
  Future<Either<Failure, List<TransactionEntity>>> getListTransactions({
    required int? page,
    required int? limit,
    required String? startDate,
    required String? endDate,
    required String? type,
  }) async {
    try {
      final res = await walletRemoteDatasource.getListTransactions(
        page: page,
        limit: limit,
        startDate: startDate,
        type: type,
        endDate: endDate,
      );
      return Right(res.map((item) => item.toEntity).toList());
    } on ServerException catch (e) {
      return Left(Failure(err: e.err, type: e.type));
    }
  }

  @override
  Future<Either<Failure, bool>> requestWithdraw({
    required double amount,
    required int bankId,
    required String bankAccountNumber,
  }) async {
    try {
      final res = await walletRemoteDatasource.requestWithdraw(
        amount: amount,
        bankId: bankId,
        bankAccountNumber: bankAccountNumber,
      );
      return Right(res);
    } on ServerException catch (e) {
      return Left(Failure(err: e.err, type: e.type));
    }
  }
}
