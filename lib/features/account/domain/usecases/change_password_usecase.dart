import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/account/domain/repos/profile_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class ChangePasswordUsecase implements Usecase<bool, ChangePasswordParam> {
  final ProfileRepository profileRepository;

  ChangePasswordUsecase({required this.profileRepository});

  @override
  Future<Either<Failure, bool>> call(ChangePasswordParam param) async {
    return await profileRepository.changePassword(
      oldPass: param.oldPass,
      newPass: param.newPass,
      newPassCon: param.newPassCon,
    );
  }
}

class ChangePasswordParam {
  final String oldPass;
  final String newPass;
  final String newPassCon;

  ChangePasswordParam({
    required this.oldPass,
    required this.newPass,
    required this.newPassCon,
  });
}
