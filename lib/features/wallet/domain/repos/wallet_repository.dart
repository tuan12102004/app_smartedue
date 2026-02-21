import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/features/wallet/domain/entities/wallet_entity.dart';
import 'package:dartz/dartz.dart';

abstract interface class WalletRepository {
  Future<Either<Failure, WalletEntity>> getBalance();

  Future<Either<Failure, bool>> checkBalance({
    required double total,
    required String type,
  });

  Future<Either<Failure, bool>> withdrawBalance({
    required String bankAccountNumber,
    required double bankId,
    required double amount,
  });
}
