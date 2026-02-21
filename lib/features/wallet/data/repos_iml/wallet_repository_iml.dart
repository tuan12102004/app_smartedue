import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/features/wallet/data/model/wallet_model.dart';

import 'package:app_smartedu_3220/features/wallet/domain/entities/wallet_entity.dart';

import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../domain/repos/wallet_repository.dart';
import '../datasource/wallet_remote_datasource.dart';

@LazySingleton(as: WalletRepository)
class WalletRepositoryIml implements WalletRepository {
  final WalletRemoteDatasource walletRemoteDatasource;

  WalletRepositoryIml({required this.walletRemoteDatasource});

  @override
  Future<Either<Failure, bool>> checkBalance({
    required double total,
    required String type,
  }) async {
    try {
      final result = await walletRemoteDatasource.checkBalance(
        total: total,
        type: type,
      );
      return Right(result);
    } catch (e) {
      return Left(Failure(err: e.toString()));
    }
  }

  @override
  Future<Either<Failure, WalletEntity>> getBalance() async {
    try {
      final result = await walletRemoteDatasource.getBalance();
      return Right(result.toEntity);
    } catch (e) {
      return Left(Failure(err: e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> withdrawBalance({
    required String bankAccountNumber,
    required double bankId,
    required double amount,
  }) async {
    try {
      final result = await walletRemoteDatasource.withdrawBalance(
        bankAccountNumber: bankAccountNumber,
        bankId: bankId,
        amount: amount,
      );
      return Right(result);
    } catch (e) {
      return Left(Failure(err: e.toString()));
    }
  }
}
