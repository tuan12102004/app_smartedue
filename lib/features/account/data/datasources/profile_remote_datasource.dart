import 'package:app_smartedu_3220/common/enums/dio_method.dart';
import 'package:app_smartedu_3220/common/enums/server_exception_type.dart';
import 'package:app_smartedu_3220/common/models/api_res_model.dart';
import 'package:app_smartedu_3220/core/consts/api_urls.dart';
import 'package:app_smartedu_3220/core/errors/server_exception.dart';
import 'package:app_smartedu_3220/core/network/dio_client.dart';
import 'package:app_smartedu_3220/features/account/data/models/profile/profile/profile_model.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

abstract interface class ProfileRemoteDatasource {
  Future<ProfileModel> getDetailUser();
  Future<bool> changePassword({
    required String oldPass,
    required String newPass,
    required String newPassCon,
  });
  Future<bool> updateUser({
    String? fullName,
    String? email,
    String? phone,
    int? bankId,
    String? bankAccountName,
    String? bankAccountNumber,
  });
}

@Injectable(as: ProfileRemoteDatasource)
class ProfileRemoteDatasourceImpl implements ProfileRemoteDatasource {
  final DioClient dioClient;

  ProfileRemoteDatasourceImpl({required this.dioClient});

  @override
  Future<ProfileModel> getDetailUser() async {
    try {
      final res = await dioClient.request(ApiUrls.detailUser, DioMethod.get);

      if (res.statusCode != 200) {
        throw ServerException(err: '', type: ServerExceptionType.systemError);
      }

      final dataParser = ApiResModel<ProfileModel>.fromJson(
        res.data,
        (rawJson) => ProfileModel.fromJson(rawJson as Map<String, dynamic>),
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
  Future<bool> changePassword({
    required String oldPass,
    required String newPass,
    required String newPassCon,
  }) async {
    try {
      final res = await dioClient.request(
        ApiUrls.changePassword,
        DioMethod.put,
        data: {
          "old_password": oldPass,
          "password": newPass,
          "password_confirmation": newPassCon,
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
  Future<bool> updateUser({
    String? fullName,
    String? email,
    String? phone,
    int? bankId,
    String? bankAccountName,
    String? bankAccountNumber,
  }) async {
    try {
      FormData formData = FormData();
      if (fullName != null) {
        formData.fields.add(MapEntry('fullname', fullName));
      }
      if (email != null) {
        formData.fields.add(MapEntry('email', email));
      }
      if (phone != null) {
        formData.fields.add(MapEntry('phone', phone));
      }
      if (bankId != null) {
        formData.fields.add(MapEntry('bank_id', bankId.toString()));
      }
      if (bankAccountName != null) {
        formData.fields.add(MapEntry('bank_account_name', bankAccountName));
      }
      if (bankAccountNumber != null) {
        formData.fields.add(MapEntry('bank_account_number', bankAccountNumber));
      }
      final res = await dioClient.request(
        ApiUrls.updateUser,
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
