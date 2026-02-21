import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/features/transaction/data/models/transaction_model.dart';

import 'package:app_smartedu_3220/features/transaction/domain/entities/transaction_entity.dart';

import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../domain/repos/transaction_repository.dart';
import '../datasource/transaction_remote_datasource.dart';

@LazySingleton(as: TransactionRepository)
class TransactionRepositoryIml implements TransactionRepository {
  final TransactionRemoteDatasource transactionRemoteDatasource;

  TransactionRepositoryIml({required this.transactionRemoteDatasource});

  @override
  Future<Either<Failure, List<TransactionEntity>>> getAllTransaction({
    required int limit,
    required int page,
    required DateTime? startDate,
    required DateTime? endDate,
  }) async {
    try {
      final result = await transactionRemoteDatasource.getAllTransaction(
        page: page,
        limit: limit,
        endDate: endDate,
        startDate: startDate,
      );
      return Right(result.map((e) => e.toEntity).toList());
    } catch (e) {
      return Left(Failure(err: e.toString()));
    }
  }
}
