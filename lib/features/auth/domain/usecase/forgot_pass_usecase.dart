import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/auth/domain/repos/auth_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class ForgotPassUsecase implements Usecase<String, ForgotPassParam> {
  final AuthRepository authRepository;

  ForgotPassUsecase({required this.authRepository});

  @override
  Future<Either<Failure, String>> call(ForgotPassParam param) async {
    return await authRepository.forgotPass(
      email: param.email,
      password: param.password,
      passwordConfirm: param.passwordConfirm,
    );
  }
}

class ForgotPassParam {
  final String email;
  final String password;
  final String passwordConfirm;

  ForgotPassParam({
    required this.email,
    required this.password,
    required this.passwordConfirm,
  });
}
