import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/param/paginator_param.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/account/domain/entities/bank_entity.dart';
import 'package:dartz/dartz.dart';

import '../repos/bank_repository.dart';

class GetAllBanksUsecase implements Usecase<List<BankEntity>,PaginatorParam>{
  final BankRepository bankRepository;
  GetAllBanksUsecase({required this.bankRepository});

  @override
  Future<Either<Failure, List<BankEntity>>> call(PaginatorParam param) async {
    return await bankRepository.getAllBanks(page: param.page, limit: param.limit);
  }
}