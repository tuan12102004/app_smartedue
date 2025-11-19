import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/notification/domain/repo/noti_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class ReadAllNotiUsecase implements Usecase<bool, NoParam> {
  final NotiRepository notiRepository;

  ReadAllNotiUsecase({required this.notiRepository});

  @override
  Future<Either<Failure, bool>> call(NoParam param) async {
    return await notiRepository.readAllNoti();
  }
}
