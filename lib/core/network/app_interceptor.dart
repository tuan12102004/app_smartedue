import 'dart:io';

import 'package:app_smartedu_3220/common/enums/shared_prefs_key.dart';
import 'package:app_smartedu_3220/core/consts/api_urls.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/core/services/shared_prefs_service.dart';
import 'package:dio/dio.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

class AppInterceptor extends Interceptor {
  final Set<String> _noAuthUrls = {
    ApiUrls.login,
    ApiUrls.checkEmailPhone,
    ApiUrls.sendOtp,
    ApiUrls.verifyOtp,
    ApiUrls.signUp,
    ApiUrls.forgotPass,
    ApiUrls.sliders,
  };

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final isConnect = await InternetConnection().hasInternetAccess;
    if (!isConnect) {
      return handler.reject(
        DioException(
          requestOptions: options,
          type: DioExceptionType.connectionError,
        ),
      );
    }

    if (!_noAuthUrls.contains(options.path)) {
      final token = sl<SharedPrefsService>().getString(
        SharedPrefsKey.accessToken,
      );

      if (token == null || JwtDecoder.isExpired(token)) {
        return handler.reject(
          DioException(
            requestOptions: options,
            type: DioExceptionType.unknown,
            error: 'expiredToken',
          ),
        );
      } else {
        options.headers[HttpHeaders.authorizationHeader] = 'Bearer $token';
        return handler.next(options);
      }
    } else {
      return handler.next(options);
    }
  }
}
