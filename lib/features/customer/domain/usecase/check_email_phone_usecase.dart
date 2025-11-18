import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../entites/email_phone_status_entity.dart';
import '../reps/customer_repository.dart';

class CheckEmailPhoneParams {
  final String? email;
  final String? phone;
  final String type;

  CheckEmailPhoneParams({
    required this.email,
    required this.phone,
    required this.type,
  });
}

@injectable
class CheckEmailPhoneUseCase
    implements Usecase<EmailPhoneStatusEntity, CheckEmailPhoneParams> {
  final CustomerRepository repository;

  CheckEmailPhoneUseCase(this.repository);

  @override
  Future<Either<Failure, EmailPhoneStatusEntity>> call(
    CheckEmailPhoneParams param,
  ) async {
    return await repository.checkEmailPhone(
      email: param.email,
      phone: param.phone,
      type: param.type,
    );
  }
}
