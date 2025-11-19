import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/auth/domain/repos/auth_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class VerifyOtpUsecase implements Usecase<bool, VerifyOtpParam> {
  final AuthRepository authRepository;

  VerifyOtpUsecase({required this.authRepository});

  @override
  Future<Either<Failure, bool>> call(VerifyOtpParam param) async {
    return await authRepository.verifyOtp(email: param.email, otp: param.otp);
  }
}

class VerifyOtpParam {
  final String email;
  final String otp;

  VerifyOtpParam({required this.email, required this.otp});
}
