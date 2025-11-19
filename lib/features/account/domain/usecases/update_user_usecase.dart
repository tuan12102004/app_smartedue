import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/account/domain/repos/profile_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class UpdateUserUsecase implements Usecase<bool, UpdateUserParam> {
  final ProfileRepository profileRepository;

  UpdateUserUsecase({required this.profileRepository});

  @override
  Future<Either<Failure, bool>> call(UpdateUserParam param) async {
    return await profileRepository.updateUser(
      fullName: param.fullName,
      email: param.email,
      phone: param.phone,
      bankId: param.bankId,
      bankAccountName: param.bankAccountName,
      bankAccountNumber: param.bankAccountNumber,
    );
  }
}

class UpdateUserParam {
  final String? fullName;
  final String? email;
  final String? phone;
  final int? bankId;
  final String? bankAccountName;
  final String? bankAccountNumber;

  UpdateUserParam({
    this.fullName,
    this.email,
    this.phone,
    this.bankId,
    this.bankAccountName,
    this.bankAccountNumber,
  });
}
