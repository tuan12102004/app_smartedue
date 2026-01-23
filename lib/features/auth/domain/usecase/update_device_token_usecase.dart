import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/auth/domain/repos/auth_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class UpdateDeviceTokenUsecase implements Usecase<bool, NoParam> {
  final AuthRepository authRepository;

  UpdateDeviceTokenUsecase({required this.authRepository});

  @override
  Future<Either<Failure, bool>> call(NoParam param) async {
    return await authRepository.updateDeviceToken();
  }
}
