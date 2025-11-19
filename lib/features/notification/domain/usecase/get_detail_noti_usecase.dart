import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/notification/domain/entity/noti_entity.dart';
import 'package:app_smartedu_3220/features/notification/domain/repo/noti_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetDetailNotiUsecase implements Usecase<NotiEntity, int> {
  final NotiRepository notiRepository;

  GetDetailNotiUsecase({required this.notiRepository});

  @override
  Future<Either<Failure, NotiEntity>> call(int param) async {
    return await notiRepository.getDetailNoti(id: param);
  }
}
