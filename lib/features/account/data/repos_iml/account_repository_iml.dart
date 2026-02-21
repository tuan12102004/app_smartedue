import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/features/account/data/models/setting_model/setting_model.dart';
import 'package:app_smartedu_3220/features/account/data/models/user_model/user_model.dart';

import 'package:app_smartedu_3220/features/account/domain/entities/setting_entity.dart';

import 'package:app_smartedu_3220/features/account/domain/entities/user_entity.dart';

import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../domain/repos/account_repository.dart';
import '../datasource/account_remote_datasource.dart';

@Injectable(as: AccountRepository)
class AccountRepositoryIml implements AccountRepository {
  final AccountRemoteDatasource accountRemoteDatasource;

  AccountRepositoryIml({required this.accountRemoteDatasource});

  @override
  Future<Either<Failure, bool>> changePassword({
    required String oldPassword,
    required String newPassword,
    required String confirmPassword,
  }) async {
    try {
      final result = await accountRemoteDatasource.changePassword(
        oldPassword: oldPassword,
        newPassword: newPassword,
        confirmPassword: confirmPassword,
      );
      return Right(result);
    } catch (e) {
      return Left(Failure(err: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<SettingEntity>>> getAllSetting() async {
    try {
      final result = await accountRemoteDatasource.getAllSetting();
      return Right(result.map((e) => e.toEntity,).toList());
    } catch (e) {
      return Left(Failure(err: e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> getDetailUser() async {
    try {
      final result = await accountRemoteDatasource.getDetailUser();
      return Right(result.toEntity);
    } catch (e) {
      return Left(Failure(err: e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> updateUser({
    required String? fullname,
    required String? email,
    required String? phone,
  }) async {
    try {
      final result = await accountRemoteDatasource.updateUser(
          fullname: fullname, email: email, phone: phone);
      return Right(result);
    } catch (e) {
      return Left(Failure(err: e.toString()));
    }
  }
}