import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../repos/account_repository.dart';

class UpdateUserParams {
  final String? fullname;
  final String? email;
  final String? phone;

  UpdateUserParams({
    required this.fullname,
    required this.email,
    required this.phone,
  });
}

@Injectable()
class UpdateUserUsecase implements Usecase<bool, UpdateUserParams> {
  final AccountRepository accountRepository;

  UpdateUserUsecase({required this.accountRepository});

  @override
  Future<Either<Failure, bool>> call(UpdateUserParams param) async {
    return await accountRepository.updateUser(
      fullname: param.fullname,
      email: param.email,
      phone: param.phone,
    );
  }
}
