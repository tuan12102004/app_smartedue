import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/param/paginator_param.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/transaction/domain/entities/transaction_entity.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../repos/transaction_repository.dart';

class GetAllTransactionParams {
  final DateTime? startDate;
  final DateTime? endDate;

  GetAllTransactionParams({required this.startDate, required this.endDate});
}

@LazySingleton()
class GetAllTransactionUsecase
    implements
        Usecase<
          List<TransactionEntity>,
          PaginatorParam<GetAllTransactionParams>
        > {
  final TransactionRepository transactionRepository;

  GetAllTransactionUsecase({required this.transactionRepository});

  @override
  Future<Either<Failure, List<TransactionEntity>>> call(
    PaginatorParam<GetAllTransactionParams> param,
  ) async {
    return await transactionRepository.getAllTransaction(
      limit: param.limit,
      page: param.page,
      endDate: param.param!.endDate,
      startDate: param.param!.startDate,
    );
  }
}
