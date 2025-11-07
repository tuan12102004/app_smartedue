import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/errors/server_exception.dart';
import 'package:app_smartedu_3220/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:app_smartedu_3220/features/auth/data/models/login_model.dart';
import 'package:app_smartedu_3220/features/auth/domain/entities/login_entity.dart';
import 'package:app_smartedu_3220/features/auth/domain/repos/auth_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDatasource authRemoteDatasource;

  AuthRepositoryImpl({required this.authRemoteDatasource});

  @override
  Future<Either<Failure, LoginEntity>> login({
    required String phone,
    required String password,
  }) async {
    try {
      final res = await authRemoteDatasource.login(
        phone: phone,
        password: password,
      );
      return Right(res.toEntity);
    } on ServerException catch (e) {
      return Left(Failure(err: e.err, type: e.type));
    }
  }

  // @override
  // Future<Either<Failure, bool>> sendOtp({required String phone}) async {
  //   try {
  //     final res = await authRemoteDatasource.sendOtp(phone: phone);
  //     return Right(res);
  //   } on ServerException catch (e) {
  //     return Left(Failure(err: e.err, type: e.type));
  //   }
  // }

  // @override
  // Future<Either<Failure, String>> signUp({
  //   required String phone,
  //   required String password,
  //   required String passwordConfirm,
  //   required String fullname,
  //   required String phone,
  //   required DateTime birthday,
  //   required int gender,
  // }) async {
  //   try {
  //     final res = await authRemoteDatasource.signUp(
  //       phone: phone,
  //       password: password,
  //       passwordConfirm: passwordConfirm,
  //       fullname: fullname,
  //       phone: phone,
  //       birthday: birthday,
  //       gender: gender,
  //     );
  //     return Right(res);
  //   } on ServerException catch (e) {
  //     return Left(Failure(err: e.err, type: e.type));
  //   }
  // }

  // @override
  // Future<Either<Failure, String>> verifyOtp({
  //   required String phone,
  //   required String otp,
  // }) async {
  //   try {
  //     final res = await authRemoteDatasource.verifyOtp(phone: phone, otp: otp);
  //     return Right(res);
  //   } on ServerException catch (e) {
  //     return Left(Failure(err: e.err, type: e.type));
  //   }
  // }

  // @override
  // Future<Either<Failure, String>> forgotPass({
  //   required String phone,
  //   required String password,
  //   required String passwordConfirm,
  // }) async {
  //   try {
  //     final res = await authRemoteDatasource.forgotPass(
  //       phone: phone,
  //       password: password,
  //       passwordConfirm: passwordConfirm,
  //     );
  //     return Right(res);
  //   } on ServerException catch (e) {
  //     return Left(Failure(err: e.err, type: e.type));
  //   }
  // }
}
