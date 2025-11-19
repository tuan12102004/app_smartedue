import 'package:app_smartedu_3220/common/enums/dio_method.dart';
import 'package:app_smartedu_3220/common/enums/server_exception_type.dart';
import 'package:app_smartedu_3220/common/models/api_res_model.dart';
import 'package:app_smartedu_3220/core/consts/api_urls.dart';
import 'package:app_smartedu_3220/core/errors/server_exception.dart';
import 'package:app_smartedu_3220/core/network/dio_client.dart';
import 'package:app_smartedu_3220/features/notification/data/model/noti_model.dart';
import 'package:injectable/injectable.dart';

abstract interface class NotiRemoteDatasource {
  Future<List<NotiModel>> getAllNoti({required int limit, required int page});
  Future<bool> readAllNoti();
  Future<NotiModel> getNotiDetail({required int id});
  Future<bool> readNoti({required int id});
  Future<bool> deleteNoti({required int id});
}

@Injectable(as: NotiRemoteDatasource)
class NotiRemoteDatasourceImpl implements NotiRemoteDatasource {
  final DioClient dioClient;

  NotiRemoteDatasourceImpl({required this.dioClient});

  @override
  Future<List<NotiModel>> getAllNoti({
    required int limit,
    required int page,
  }) async {
    try {
      final res = await dioClient.request(
        ApiUrls.allNotifications,
        DioMethod.get,
        param: {'limit': limit, 'page': page},
      );

      if (res.statusCode != 200) {
        throw ServerException(err: '', type: ServerExceptionType.systemError);
      }

      final dataParser = ApiResModel<List<NotiModel>>.fromJson(
        res.data,
        (rawJson) => List<NotiModel>.from(
          ((rawJson as Map<String, dynamic>)['notification'] as List<dynamic>)
              .map((el) => NotiModel.fromJson(el)),
        ),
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
  Future<bool> readAllNoti() async {
    try {
      final res = await dioClient.request(ApiUrls.readAllNoti, DioMethod.get);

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
  Future<NotiModel> getNotiDetail({required int id}) async {
    try {
      final res = await dioClient.request(
        "${ApiUrls.allNotifications}/$id",
        DioMethod.get,
      );

      if (res.statusCode != 200) {
        throw ServerException(err: '', type: ServerExceptionType.systemError);
      }

      final dataParser = ApiResModel<NotiModel>.fromJson(
        res.data,
        (rawJson) => NotiModel.fromJson(rawJson as Map<String, dynamic>),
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
  Future<bool> readNoti({required int id}) async {
    try {
      final res = await dioClient.request(
        ApiUrls.readNoti,
        DioMethod.put,
        data: {"id": id},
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
  Future<bool> deleteNoti({required int id}) async {
    try {
      final res = await dioClient.request(
        "${ApiUrls.allNotifications}/$id",
        DioMethod.delete,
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
