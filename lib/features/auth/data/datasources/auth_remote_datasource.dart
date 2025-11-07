import 'package:app_smartedu_3220/common/enums/dio_method.dart';
import 'package:app_smartedu_3220/common/enums/server_exception_type.dart';
import 'package:app_smartedu_3220/core/consts/api_urls.dart';
import 'package:app_smartedu_3220/core/errors/server_exception.dart';
import 'package:app_smartedu_3220/core/network/dio_client.dart';
import 'package:app_smartedu_3220/features/auth/data/models/login_model.dart';
import 'package:injectable/injectable.dart';

abstract interface class AuthRemoteDatasource {
  Future<LoginModel> login({required String phone, required String password});

  // Future<bool> sendOtp({required String email});

  // Future<String> verifyOtp({required String email, required String otp});

  // Future<String> signUp({
  //   required String email,
  //   required String password,
  //   required String passwordConfirm,
  //   required String fullname,
  //   required String phone,
  //   required DateTime birthday,
  //   required int gender,
  // });

  // Future<String> forgotPass({
  //   required String email,
  //   required String password,
  //   required String passwordConfirm,
  // });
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

  // @override
  // Future<bool> sendOtp({required String email}) async {
  //   try {
  //     final res = await dioClient.request(
  //       ApiUrls.sendOtp,
  //       DioMethod.post,
  //       data: {"email": email},
  //     );

  //     if (res.statusCode != 200) {
  //       throw ServerException(err: '', type: ServerExceptionType.systemError);
  //     }

  //     return res.data['data'] as bool;
  //   } on ServerException {
  //     rethrow;
  //   } catch (e) {
  //     throw ServerException(
  //       err: e.toString(),
  //       type: ServerExceptionType.systemError,
  //     );
  //   }
  // }

  // @override
  // Future<String> signUp({
  //   required String email,
  //   required String password,
  //   required String passwordConfirm,
  //   required String fullname,
  //   required String phone,
  //   required DateTime birthday,
  //   required int gender,
  // }) async {
  //   try {
  //     final res = await dioClient.request(
  //       ApiUrls.signUp,
  //       DioMethod.post,
  //       data: {
  //         "email": email,
  //         "password": password,
  //         "password_confirmation": passwordConfirm,
  //         "fullname": fullname,
  //         "phone": phone.replaceAll(" ", ""),
  //         "birthday": DateFormat("yyyy-MM-dd").format(birthday),
  //         "gender": gender,
  //       },
  //     );

  //     if (res.statusCode != 200) {
  //       throw ServerException(err: '', type: ServerExceptionType.systemError);
  //     }

  //     return res.data['message'] as String;
  //   } on ServerException {
  //     rethrow;
  //   } catch (e) {
  //     throw ServerException(
  //       err: e.toString(),
  //       type: ServerExceptionType.systemError,
  //     );
  //   }
  // }

  // @override
  // Future<String> verifyOtp({required String email, required String otp}) async {
  //   try {
  //     final res = await dioClient.request(
  //       ApiUrls.verifyOtp,
  //       DioMethod.post,
  //       data: {"email": email, "otp": otp},
  //     );

  //     if (res.statusCode != 200) {
  //       throw ServerException(err: '', type: ServerExceptionType.systemError);
  //     }

  //     return res.data['message'] as String;
  //   } on ServerException {
  //     rethrow;
  //   } catch (e) {
  //     throw ServerException(
  //       err: e.toString(),
  //       type: ServerExceptionType.systemError,
  //     );
  //   }
  // }

  // @override
  // Future<String> forgotPass({
  //   required String email,
  //   required String password,
  //   required String passwordConfirm,
  // }) async {
  //   try {
  //     final res = await dioClient.request(
  //       ApiUrls.forgotPass,
  //       DioMethod.put,
  //       data: {
  //         "email": email,
  //         "password": password,
  //         "password_confirmation": passwordConfirm,
  //       },
  //     );

  //     if (res.statusCode != 200) {
  //       throw ServerException(err: '', type: ServerExceptionType.systemError);
  //     }

  //     return res.data['message'] as String;
  //   } on ServerException {
  //     rethrow;
  //   } catch (e) {
  //     throw ServerException(
  //       err: e.toString(),
  //       type: ServerExceptionType.systemError,
  //     );
  //   }
  // }
}
