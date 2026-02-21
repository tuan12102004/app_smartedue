import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/features/account/domain/entities/setting_entity.dart';
import 'package:app_smartedu_3220/features/account/domain/entities/user_entity.dart';
import 'package:dartz/dartz.dart';

abstract interface class AccountRepository {
  Future<Either<Failure, List<SettingEntity>>> getAllSetting();

  Future<Either<Failure, UserEntity>> getDetailUser();

  Future<Either<Failure, bool>> updateUser({
    required String? fullname,
    required String? email,
    required String? phone,
  });
  Future<Either<Failure, bool>> changePassword({
    required String oldPassword,
    required String newPassword,
    required String confirmPassword,
  });
}
