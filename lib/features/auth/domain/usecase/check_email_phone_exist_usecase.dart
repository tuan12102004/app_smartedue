import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/auth/domain/entities/email_phone_exist_entity.dart';
import 'package:app_smartedu_3220/features/auth/domain/repos/auth_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class CheckEmailPhoneExistUsecase
    implements Usecase<EmailPhoneExistEntity, CheckEmailPhoneParams> {
  final AuthRepository authRepository;

  CheckEmailPhoneExistUsecase({required this.authRepository});

  @override
  Future<Either<Failure, EmailPhoneExistEntity>> call(
    CheckEmailPhoneParams param,
  ) async {
    return await authRepository.checkEmailPhoneExist(
      phone: param.phone,
      email: param.email,
    );
  }
}

class CheckEmailPhoneParams {
  final String phone;
  final String email;

  CheckEmailPhoneParams({required this.phone, required this.email});
}
