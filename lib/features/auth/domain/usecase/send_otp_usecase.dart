import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/auth/domain/repos/auth_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class SendOtpUsecase implements Usecase<bool, String> {
  final AuthRepository authRepository;

  SendOtpUsecase({required this.authRepository});

  @override
  Future<Either<Failure, bool>> call(String email) async {
    return await authRepository.sendOtp(email: email);
  }
}
