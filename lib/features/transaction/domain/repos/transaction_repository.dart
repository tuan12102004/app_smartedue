import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/features/transaction/domain/entities/transaction_entity.dart';
import 'package:dartz/dartz.dart';

abstract interface class TransactionRepository {
  Future<Either<Failure, List<TransactionEntity>>> getAllTransaction({
    required int limit,
    required int page,
    required DateTime? startDate,
    required DateTime? endDate,
  });
}
