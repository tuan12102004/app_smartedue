import 'package:app_smartedu_3220/common/enums/dialog_type.dart';
import 'package:app_smartedu_3220/common/enums/dio_method.dart';
import 'package:app_smartedu_3220/common/enums/server_exception_type.dart';
import 'package:app_smartedu_3220/core/errors/server_exception.dart';
import 'package:app_smartedu_3220/core/network/app_interceptor.dart';
import 'package:app_smartedu_3220/core/utils/navigator_key_service.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class DioClient {
  final Dio _dio;
  DioClient()
    : _dio =
          Dio(
              BaseOptions(
                baseUrl: dotenv.get('API_DOMAIN_URL'),
                headers: {"X-TOKEN-ACCESS": dotenv.get('API_KEY')},
                responseType: ResponseType.json,
                sendTimeout: const Duration(seconds: 8),
                receiveTimeout: const Duration(seconds: 30),
              ),
            )
            ..interceptors.addAll([
              LogInterceptor(
                request: true,
                requestBody: true,
                requestHeader: true,
                logPrint: print,
              ),
              AppInterceptor(),
            ]);

  // Request
  Future<Response> request(
    String endpoint,
    DioMethod method, {
    Map<String, dynamic>? param,
    Object? data,
  }) async {
    try {
      switch (method) {
        case DioMethod.get:
          return await _dio.get(endpoint, queryParameters: param);
        case DioMethod.post:
          return await _dio.post(endpoint, queryParameters: param, data: data);
        case DioMethod.put:
          return await _dio.put(endpoint, queryParameters: param, data: data);
        case DioMethod.delete:
          return await _dio.delete(
            endpoint,
            queryParameters: param,
            data: data,
          );
      }
    } on DioException catch (e) {
      final errType = e.type;
      if (e.response != null && e.response!.statusCode == 401) {
        final navigatorKey = NavigatorKeyService.instance.navigatorKey;
        final context = navigatorKey.currentContext;
        if (context != null) {
          onLogout(context, type: DialogType.ok);
        }
      }

      if (errType == DioExceptionType.unknown && e.error == 'expiredToken') {
        // If token is expired
        throw ServerException(err: "", type: ServerExceptionType.expiredToken);
      } else if (errType == DioExceptionType.connectionError) {
        // If no internet connection
        throw ServerException(
          err: "",
          type: ServerExceptionType.noInternetConnection,
        );
      } else if (errType == DioExceptionType.receiveTimeout) {
        // If no receive timeout
        throw ServerException(
          err: "",
          type: ServerExceptionType.noInternetConnection,
        );
      } else {
        // Else
        throw ServerException(
          err: _getErrorTexts(e.response?.data as Map<String, dynamic>),
        );
      }
    } catch (e) {
      throw ServerException(err: e.toString());
    }
  }

  // Get error texts
  String _getErrorTexts(Map<String, dynamic> validateMessages) {
    if (validateMessages.containsKey('message_validate')) {
      final errMessages =
          validateMessages['message_validate'] as Map<String, dynamic>;

      if (errMessages.containsKey("email")) {
        return errMessages["email"].first;
      } else if (errMessages.containsKey("password")) {
        // Password
        return errMessages["password"].first;
      } else if (errMessages.containsKey("phone")) {
        // Phone
        return errMessages["phone"].first;
      } else if (errMessages.containsKey("fullname")) {
        // Full name
        return errMessages["fullname"].first;
      } else if (errMessages.containsKey("birthday")) {
        // Birthday
        return errMessages["birthday"].first;
      } else if (errMessages.containsKey("gender")) {
        return errMessages["gender"].first;
      } else if (errMessages.containsKey("name")) {
        return errMessages["name"].first;
      }
    }
    return validateMessages.containsKey("message")
        ? validateMessages["message"]
        : '';
  }
}
