import 'package:app_smartedu_3220/common/enums/dio_method.dart';
import 'package:app_smartedu_3220/common/enums/server_exception_type.dart';
import 'package:app_smartedu_3220/common/models/api_res_model.dart';
import 'package:app_smartedu_3220/core/consts/api_urls.dart';
import 'package:app_smartedu_3220/core/errors/server_exception.dart';
import 'package:app_smartedu_3220/core/network/dio_client.dart';
import 'package:app_smartedu_3220/features/auth/data/models/email_phone_exist/email_phone_exist_model.dart';
import 'package:app_smartedu_3220/features/auth/data/models/login_model/login_model.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:injectable/injectable.dart';

abstract interface class AuthRemoteDatasource {
  Future<LoginModel> login({required String phone, required String password});

  Future<EmailPhoneExistModel> checkEmailPhoneExist({
    required String phone,
    required String email,
  });

  Future<bool> sendOtp({required String email});

  Future<bool> verifyOtp({required String email, required String otp});

  Future<String> signUp({
    required String email,
    required String password,
    required String passwordConfirm,
    required String fullname,
    required String phone,
    // required String birthday,
    // required int gender,
  });

  Future<String> forgotPass({
    required String email,
    required String password,
    required String passwordConfirm,
  });

  Future<bool> updateDeviceToken();
}

@Injectable(as: AuthRemoteDatasource)
class AuthRemoteDatasourceImpl implements AuthRemoteDatasource {
  final DioClient dioClient;

  AuthRemoteDatasourceImpl({required this.dioClient});

  @override
  Future<LoginModel> login({
    required String phone,
    required String password,
  }) async {
    try {
      final formatPhone = phone.replaceAll(" ", "");
      final res = await dioClient.request(
        ApiUrls.login,
        DioMethod.post,
        data: {"username": formatPhone, "password": password},
      );

      if (res.statusCode != 200) {
        throw ServerException(err: '', type: ServerExceptionType.systemError);
      }

      final dataParser = LoginModel.fromJson(res.data);
      return dataParser;
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(
        err: e.toString(),
        type: ServerExceptionType.systemError,
      );
    }
  }

  @override
  Future<EmailPhoneExistModel> checkEmailPhoneExist({
    required String phone,
    required String email,
  }) async {
    try {
      final phoneFormat = phone.replaceAll(" ", "");
      final res = await dioClient.request(
        ApiUrls.checkEmailPhone,
        DioMethod.post,
        data: {"email": email, "phone": phoneFormat, "type": "staff"},
      );

      if (res.statusCode != 200) {
        throw ServerException(err: '', type: ServerExceptionType.systemError);
      }

      final dataParser = ApiResModel<EmailPhoneExistModel>.fromJson(
        res.data,
        (json) => EmailPhoneExistModel.fromJson(json as Map<String, dynamic>),
      );

      return dataParser.data!;
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(
        err: e.toString(),
        type: ServerExceptionType.systemError,
      );
    }
  }

  @override
  Future<bool> sendOtp({required String email}) async {
    try {
      final res = await dioClient.request(
        ApiUrls.sendOtp,
        DioMethod.post,
        data: {"type": "email", "value": email},
      );

      if (res.statusCode != 200) {
        throw ServerException(err: '', type: ServerExceptionType.systemError);
      }

      return res.data['data'] as bool;
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(
        err: e.toString(),
        type: ServerExceptionType.systemError,
      );
    }
  }

  @override
  Future<String> signUp({
    required String email,
    required String password,
    required String passwordConfirm,
    required String fullname,
    required String phone,
    // required String birthday,
    // required int gender,
  }) async {
    try {
      final res = await dioClient.request(
        ApiUrls.signUp,
        DioMethod.post,
        data: {
          "email": email,
          "password": password,
          "password_confirmation": passwordConfirm,
          "fullname": fullname,
          "phone": phone.replaceAll(" ", ""),
          // "birthday": birthday,
          // "gender": gender,
        },
      );

      if (res.statusCode != 200) {
        throw ServerException(err: '', type: ServerExceptionType.systemError);
      }

      return res.data['message'] as String;
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(
        err: e.toString(),
        type: ServerExceptionType.systemError,
      );
    }
  }

  @override
  Future<bool> verifyOtp({required String email, required String otp}) async {
    try {
      final res = await dioClient.request(
        ApiUrls.verifyOtp,
        DioMethod.post,
        data: {"value": email, "otp": otp, "type": "email"},
      );

      if (res.statusCode != 200) {
        throw ServerException(err: '', type: ServerExceptionType.systemError);
      }

      return true;
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(
        err: e.toString(),
        type: ServerExceptionType.systemError,
      );
    }
  }

  @override
  Future<String> forgotPass({
    required String email,
    required String password,
    required String passwordConfirm,
  }) async {
    try {
      final res = await dioClient.request(
        ApiUrls.forgotPass,
        DioMethod.put,
        data: {
          "type": "email",
          "value": email,
          "password": password,
          "password_confirmation": passwordConfirm,
        },
      );

      if (res.statusCode != 200) {
        throw ServerException(err: '', type: ServerExceptionType.systemError);
      }

      return res.data['message'] as String;
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(
        err: e.toString(),
        type: ServerExceptionType.systemError,
      );
    }
  }

  @override
  Future<bool> updateDeviceToken() async {
    try {
      final String? deviceToken = await FirebaseMessaging.instance.getToken();
      print(deviceToken);

      final res = await dioClient.request(
        ApiUrls.updateDeviceToken,
        DioMethod.put,
        data: {"device_token": deviceToken},
      );

      if (res.statusCode != 200) {
        throw ServerException(err: '', type: ServerExceptionType.systemError);
      }

      return true;
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(
        err: e.toString(),
        type: ServerExceptionType.systemError,
      );
    }
  }
}
