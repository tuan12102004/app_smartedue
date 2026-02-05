import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/auth/domain/repos/auth_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class SignUpUsecase implements Usecase<String, SignUpParam> {
  final AuthRepository authRepository;

  SignUpUsecase({required this.authRepository});

  @override
  Future<Either<Failure, String>> call(SignUpParam param) async {
    return await authRepository.signUp(
      email: param.email,
      password: param.password,
      passwordConfirm: param.passwordConfirm,
      fullname: param.fullname,
      phone: param.phone,
      // birthday: param.birthday,
      // gender: param.gender,
    );
  }
}

class SignUpParam {
  final String email;
  final String password;
  final String passwordConfirm;
  final String fullname;
  final String phone;
  // final String birthday;
  // final int gender;

  SignUpParam({
    required this.email,
    required this.password,
    required this.passwordConfirm,
    required this.fullname,
    required this.phone,
    // required this.birthday,
    // required this.gender,
  });
}
