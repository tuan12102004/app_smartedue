import 'package:app_smartedu_3220/common/models/param/paginator_param.dart';
import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/account/domain/entities/general/support_entity.dart';
import 'package:app_smartedu_3220/features/account/domain/repos/general_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetSupportsUsecase
    implements Usecase<List<SupportEntity>, PaginatorParam<String>> {
  final GeneralRepository generalRepository;

  GetSupportsUsecase({required this.generalRepository});

  @override
  Future<Either<Failure, List<SupportEntity>>> call(
    PaginatorParam<String> param,
  ) async {
    return await generalRepository.getSupports(
      limit: param.limit,
      page: param.page,
      keyword: param.param,
    );
  }
}
