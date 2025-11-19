import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/features/account/domain/entities/profile/profile_entity.dart';
import 'package:dartz/dartz.dart';

abstract interface class ProfileRepository {
  Future<Either<Failure, ProfileEntity>> getDetailUser();
  Future<Either<Failure, bool>> changePassword({
    required String oldPass,
    required String newPass,
    required String newPassCon,
  });
  Future<Either<Failure, bool>> updateUser({
    String? fullName,
    String? email,
    String? phone,
    int? bankId,
    String? bankAccountName,
    String? bankAccountNumber,
  });
}
