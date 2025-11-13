import 'dart:io';
import 'package:app_smartedu_3220/features/customer/data/models/email_phone_model/email_phone_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:injectable/injectable.dart';
import 'package:app_smartedu_3220/common/enums/dio_method.dart';
import 'package:app_smartedu_3220/common/models/api_res_model/api_res_model.dart';
import 'package:app_smartedu_3220/core/consts/api_urls.dart';
import 'package:app_smartedu_3220/core/errors/server_exception.dart';
import 'package:app_smartedu_3220/core/network/dio_client.dart';
import 'package:dio/dio.dart';

import '../../../../common/enums/server_exception_type.dart';
import '../models/customer_model/customer_model.dart';

abstract interface class CustomerRemoteDatasource {
  Future<List<CustomerModel>> searchAndGetAllCustomer({
    required int page,
    required int limit,
    required int status,
    required String? query,
  });

  Future<bool> addNewCustomer({
    required String fullname,
    required String birthday,
    required int gender,
    required String phone,
    required String email,
    required String customerType,
    required String unitCode,
    required int wardId,
    required int schoolId,
    required int provinceId,
    required int areaId,
    required String position,
    required String notes,
    required String customerRequirements,
    required File avatar,
  });

  Future<bool> updateProfileCustomer({
    required int id,
    required String fullname,
    required String birthday,
    required int gender,
    required String phone,
    required String email,
    required String customerType,
    required String customerTypeChange,
    required int schoolId,
    required int wardId,
    required int provinceId,
    required int areaId,
    required String position,
    required String unitCode,
    required String notes,
    required String customerRequirements,
    required File? avatar,
  });

  Future<CustomerModel> getDetailCustomer({required int id});

  Future<EmailPhoneModel> checkEmailPhone(
    String? email,
    String? phone,
    String type,
  );
}

@LazySingleton(as: CustomerRemoteDatasource)
class CustomerRemoteDatasourceIml implements CustomerRemoteDatasource {
  final DioClient dioClient;

  CustomerRemoteDatasourceIml({required this.dioClient});

  @override
  Future<bool> addNewCustomer({
    required String fullname,
    required String birthday,
    required int gender,
    required String phone,
    required String email,
    required String customerType,
    required String unitCode,
    required int wardId,
    required int schoolId,
    required int provinceId,
    required int areaId,
    required String position,
    required String notes,
    required String customerRequirements,
    required File avatar,
  }) async {
    try {
      final formData = FormData.fromMap({
        'fullname': fullname,
        'birthday': birthday,
        'gender': gender,
        'phone': phone,
        'email': email,
        'address': customerType,
        'ward_id': wardId,
        'school_id': schoolId,
        'province_id': provinceId,
        'area_id': areaId,
        'position': position,
        'unit_code': unitCode,
        'notes': notes,
        'customer_requirements': customerRequirements,
        'avatar': await MultipartFile.fromFile(avatar.path),
      });

      final res = await dioClient.request(
        ApiUrls.addNewCustomer,
        DioMethod.post,
        data: formData,
      );

      final data = res.data['data'];
      debugPrint('✅ Khách hàng mới tạo thành công: $data');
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
  Future<CustomerModel> getDetailCustomer({required int id}) async {
    try {
      final res = await dioClient.request(
        '${ApiUrls.getDetailCustomer}/$id',
        DioMethod.get,
      );
      print('🟢 API response data: ${res.data}');
      if (res.statusCode != 200) {
        throw ServerException(err: '', type: ServerExceptionType.systemError);
      }
      final dataParSer = ApiResModel<CustomerModel>.fromJson(
        res.data,
        (rawJson) => CustomerModel.fromJson(rawJson as Map<String, dynamic>),
      );
      print('🟢 Parsed CustomerModel: ${dataParSer.data}');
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
  Future<List<CustomerModel>> searchAndGetAllCustomer({
    required int page,
    required int limit,
    required int status,
    required String? query,
  }) async {
    try {
      final res = await dioClient.request(
        ApiUrls.getAllCustomer,
        DioMethod.get,
        param: {
          'page': page,
          'limit': limit,
          'status': status,
          if (query != null) 'search': query,
        },
      );
      if (res.statusCode != 200) {
        throw ServerException(err: '', type: ServerExceptionType.systemError);
      }
      final data = res.data['data']?['customers'] as List<dynamic>? ?? [];

      final customerList = data
          .map((e) => CustomerModel.fromJson(e as Map<String, dynamic>))
          .toList();

      return customerList;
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
  Future<bool> updateProfileCustomer({
    required int id,
    required String fullname,
    required String birthday,
    required int gender,
    required String phone,
    required String email,
    required String customerType,
    required String customerTypeChange,
    required int wardId,
    required int schoolId,
    required int provinceId,
    required int areaId,
    required String position,
    required String notes,
    required String unitCode,
    required String customerRequirements,
    File? avatar, // nullable
    String? oldAvatarUrl, // link avatar cũ
  }) async {
    try {
      final formData = FormData.fromMap({
        'id': id,
        'fullname': fullname,
        'birthday': birthday,
        'gender': gender,
        'phone': phone,
        'email': email,
        'address': customerType,
        'school_id': schoolId,
        'ward_id': wardId,
        'customer_type': customerTypeChange,
        'province_id': provinceId,
        'area_id': areaId,
        'position': position,
        'notes': notes,
        'unit_code': unitCode,
        'customer_requirements': customerRequirements,
      });

      await _appendAvatarToFormData(
        formData: formData,
        newAvatar: avatar,
        oldAvatarUrl: oldAvatarUrl,
      );

      final res = await dioClient.request(
        ApiUrls.updateProfileCustomer,
        DioMethod.post,
        data: formData,
      );
      if (res.statusCode != 200) {
        throw ServerException(err: '', type: ServerExceptionType.systemError);
      }
      print('🟢 API response data: ${res.data}');

      if (res.statusCode == 200) return true;
      return false;
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(err: e.toString());
    }
  }

  @override
  Future<EmailPhoneModel> checkEmailPhone(
    String? email,
    String? phone,
    String type,
  ) async {
    try {
      final res = await dioClient.request(
        ApiUrls.checkEmailAndPhone,
        DioMethod.post,
        data: {'email': email, 'phone': phone, 'type': type},
      );

      if (res.statusCode != 200) {
        throw ServerException(
          err: 'haha',
          type: ServerExceptionType.systemError,
        );
      }

      final result = EmailPhoneModel.fromJson(res.data['data']);
      // In ra để debug
      print('CheckEmailPhone API result: ${res.data['data']}');
      print(
        'Email exists: ${result.emailExists}, Phone exists: ${result.phoneExists}',
      );
      return result;
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(err: e.toString());
    }
  }

  Future<void> _appendAvatarToFormData({
    required FormData formData,
    required File? newAvatar,
    required String? oldAvatarUrl,
  }) async {
    if (newAvatar != null) {
      formData.files.add(
        MapEntry('avatar', await MultipartFile.fromFile(newAvatar.path)),
      );
    } else if (oldAvatarUrl != null && oldAvatarUrl.isNotEmpty) {
      formData.fields.add(MapEntry('avatar', oldAvatarUrl));
    }
  }
}
