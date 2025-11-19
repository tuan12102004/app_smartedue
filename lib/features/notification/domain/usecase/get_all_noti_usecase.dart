import 'package:app_smartedu_3220/common/models/param/paginator_param.dart';
import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/notification/domain/entity/noti_entity.dart';
import 'package:app_smartedu_3220/features/notification/domain/repo/noti_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetAllNotiUsecase
    implements Usecase<List<NotiEntity>, PaginatorParam<NoParam>> {
  final NotiRepository notiRepository;

  GetAllNotiUsecase({required this.notiRepository});

  @override
  Future<Either<Failure, List<NotiEntity>>> call(
    PaginatorParam<NoParam> param,
  ) async {
    return await notiRepository.getAllNoti(
      limit: param.limit,
      page: param.page,
    );
  }
}
