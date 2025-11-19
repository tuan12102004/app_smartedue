import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/notification/domain/repo/noti_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class ReadNotiUsecase implements Usecase<bool, int> {
  final NotiRepository notiRepository;

  ReadNotiUsecase({required this.notiRepository});

  @override
  Future<Either<Failure, bool>> call(int param) async {
    return await notiRepository.readNoti(id: param);
  }
}
