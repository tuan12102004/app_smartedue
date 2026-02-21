import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../repos/account_repository.dart';

class ChangePasswordParams {
  final String oldPassword;
  final String newPassword;
  final String confirmPassword;

  ChangePasswordParams({
    required this.oldPassword,
    required this.newPassword,
    required this.confirmPassword,
  });
}

@Injectable()
class ChangePasswordUsecase implements Usecase<bool, ChangePasswordParams> {
  final AccountRepository accountRepository;

  ChangePasswordUsecase({required this.accountRepository});

  @override
  Future<Either<Failure, bool>> call(ChangePasswordParams param) async {
    return await accountRepository.changePassword(
      oldPassword: param.oldPassword,
      newPassword: param.newPassword,
      confirmPassword: param.confirmPassword,
    );
  }
}
