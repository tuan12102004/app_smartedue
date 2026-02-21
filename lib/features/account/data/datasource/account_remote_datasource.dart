import 'package:app_smartedu_3220/common/enums/dio_method.dart';
import 'package:app_smartedu_3220/common/models/api_res_model/api_res_model.dart';
import 'package:app_smartedu_3220/core/consts/api_urls.dart';
import 'package:app_smartedu_3220/core/errors/server_exception.dart';
import 'package:app_smartedu_3220/core/network/dio_client.dart';
import 'package:app_smartedu_3220/features/account/data/models/setting_model/setting_model.dart';
import 'package:app_smartedu_3220/features/account/data/models/user_model/user_model.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../../../common/enums/server_exception_type.dart';

abstract interface class AccountRemoteDatasource {
  Future<List<SettingModel>> getAllSetting();

  Future<UserModel> getDetailUser();

  Future<bool> updateUser({
    required String? fullname,
    required String? email,
    required String? phone,
  });

  Future<bool> changePassword({
    required String oldPassword,
    required String newPassword,
    required String confirmPassword,
  });
}

@Injectable(as: AccountRemoteDatasource)
class AccountRemoteDatasourceIml implements AccountRemoteDatasource {
  final DioClient dioClient;

  AccountRemoteDatasourceIml({required this.dioClient});

  @override
  Future<bool> changePassword({
    required String oldPassword,
    required String newPassword,
    required String confirmPassword,
  }) async {
    try {
      final res = await dioClient.request(
        ApiUrls.changePassword,
        DioMethod.put,
        data: {
          'old_password': oldPassword,
          'password': newPassword,
          'password_confirmation': confirmPassword,
        },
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
  Future<List<SettingModel>> getAllSetting() async {
    try {
      final res = await dioClient.request(ApiUrls.setting, DioMethod.get);

      if (res.statusCode != 200) {
        throw ServerException(err: '', type: ServerExceptionType.systemError);
      }
      final dataParSer = ApiResModel<List<SettingModel>>.fromJson(
        res.data,
        (json) => (json as List<dynamic>)
            .map((e) => SettingModel.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
      return dataParSer.data ?? [];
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
  Future<UserModel> getDetailUser() async {
    try {
      final res = await dioClient.request(ApiUrls.detailUsers, DioMethod.get);
      if (res.statusCode != 200) {
        throw ServerException(err: '', type: ServerExceptionType.systemError);
      }
      final dataParSer = ApiResModel<UserModel>.fromJson(
        res.data,
        (json) => UserModel.fromJson(json as Map<String, dynamic>),
      );
      return dataParSer.data!;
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
  Future<bool> updateUser({
    required String? fullname,
    required String? email,
    required String? phone,
  }) async {
    try {
      final formData = FormData();
      if (fullname != null) {
        formData.fields.add(MapEntry('fullname', fullname));
      }
      if (email != null) {
        formData.fields.add(MapEntry('email', email));
      }
      if (phone != null) {
        formData.fields.add(MapEntry('phone', phone));
      }
      final res = await dioClient.request(
        ApiUrls.updateUsers,
        DioMethod.post,
        data: formData,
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
