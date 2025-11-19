import 'package:app_smartedu_3220/common/models/param/paginator_param.dart';
import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/wallet/domain/entities/transaction_entity.dart';
import 'package:app_smartedu_3220/features/wallet/domain/repo/wallet_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetListTransactionsUsecase
    implements
        Usecase<
          List<TransactionEntity>,
          PaginatorParam<GetListTransactionsParams>
        > {
  final WalletRepository walletRepository;

  GetListTransactionsUsecase({required this.walletRepository});

  @override
  Future<Either<Failure, List<TransactionEntity>>> call(
    PaginatorParam<GetListTransactionsParams> param,
  ) async {
    return await walletRepository.getListTransactions(
      page: param.page,
      limit: param.limit,
      startDate: param.param?.startDate,
      endDate: param.param?.endDate,
      type: param.param?.type,
    );
  }
}

class GetListTransactionsParams {
  final String? startDate;
  final String? endDate;
  final String? type;

  GetListTransactionsParams({
    required this.startDate,
    required this.endDate,
    required this.type,
  });
}
