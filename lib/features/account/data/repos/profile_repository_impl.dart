import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/errors/server_exception.dart';
import 'package:app_smartedu_3220/features/account/data/datasources/profile_remote_datasource.dart';
import 'package:app_smartedu_3220/features/account/data/models/profile/profile/profile_model.dart';
import 'package:app_smartedu_3220/features/account/domain/entities/profile/profile_entity.dart';
import 'package:app_smartedu_3220/features/account/domain/repos/profile_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ProfileRepository)
class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDatasource profileRemoteDatasource;

  ProfileRepositoryImpl({required this.profileRemoteDatasource});

  @override
  Future<Either<Failure, ProfileEntity>> getDetailUser() async {
    try {
      final res = await profileRemoteDatasource.getDetailUser();
      return Right(res.toEntity);
    } on ServerException catch (e) {
      return Left(Failure(err: e.err, type: e.type));
    }
  }

  @override
  Future<Either<Failure, bool>> changePassword({
    required String oldPass,
    required String newPass,
    required String newPassCon,
  }) async {
    try {
      final res = await profileRemoteDatasource.changePassword(
        oldPass: oldPass,
        newPass: newPass,
        newPassCon: newPassCon,
      );
      return Right(res);
    } on ServerException catch (e) {
      return Left(Failure(err: e.err, type: e.type));
    }
  }

  @override
  Future<Either<Failure, bool>> updateUser({
    String? fullName,
    String? email,
    String? phone,
    int? bankId,
    String? bankAccountName,
    String? bankAccountNumber,
  }) async {
    try {
      final res = await profileRemoteDatasource.updateUser(
        fullName: fullName,
        email: email,
        phone: phone,
        bankId: bankId,
        bankAccountName: bankAccountName,
        bankAccountNumber: bankAccountNumber,
      );
      return Right(res);
    } on ServerException catch (e) {
      return Left(Failure(err: e.err, type: e.type));
    }
  }
}
