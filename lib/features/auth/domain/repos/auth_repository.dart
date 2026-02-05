import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/features/auth/domain/entities/email_phone_exist_entity.dart';
import 'package:app_smartedu_3220/features/auth/domain/entities/login_entity.dart';
import 'package:dartz/dartz.dart';

abstract interface class AuthRepository {
  Future<Either<Failure, LoginEntity>> login({
    required String phone,
    required String password,
  });

  Future<Either<Failure, EmailPhoneExistEntity>> checkEmailPhoneExist({
    required String phone,
    required String email,
  });

  Future<Either<Failure, bool>> sendOtp({
    required String email,
  });

  Future<Either<Failure, bool>> verifyOtp({
    required String email,
    required String otp,
  });

  Future<Either<Failure, String>> signUp({
    required String email,
    required String password,
    required String passwordConfirm,
    required String fullname,
    required String phone,
    // required String birthday,
    // required int gender,
  });

  Future<Either<Failure, String>> forgotPass({
    required String email,
    required String password,
    required String passwordConfirm,
  });

  Future<Either<Failure, bool>> updateDeviceToken();
}