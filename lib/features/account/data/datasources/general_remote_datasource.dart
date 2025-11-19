import 'package:app_smartedu_3220/common/enums/dio_method.dart';
import 'package:app_smartedu_3220/common/enums/server_exception_type.dart';
import 'package:app_smartedu_3220/common/models/api_res_model.dart';
import 'package:app_smartedu_3220/core/consts/api_urls.dart';
import 'package:app_smartedu_3220/core/errors/server_exception.dart';
import 'package:app_smartedu_3220/core/network/dio_client.dart';
import 'package:app_smartedu_3220/features/account/data/models/general/setting/setting_model.dart';
import 'package:app_smartedu_3220/features/account/data/models/general/support/support_model.dart';
import 'package:injectable/injectable.dart';

abstract interface class GeneralRemoteDatasource {
  Future<List<SettingModel>> getSettingGeneral();

  Future<List<SupportModel>> getSupports({
    required int limit,
    required int page,
    required String? keyword,
  });

  Future<SupportModel> getSupportDetail({required int id});
}

@Injectable(as: GeneralRemoteDatasource)
class GeneralRemoteDatasourceImpl implements GeneralRemoteDatasource {
  final DioClient dioClient;

  GeneralRemoteDatasourceImpl({required this.dioClient});

  @override
  Future<List<SettingModel>> getSettingGeneral() async {
    try {
      final res = await dioClient.request(ApiUrls.general, DioMethod.get);

      if (res.statusCode != 200) {
        throw ServerException(err: '', type: ServerExceptionType.systemError);
      }

      final dataParser = ApiResModel<List<SettingModel>>.fromJson(
        res.data,
        (rawJson) => List<SettingModel>.from(
          (rawJson as List<dynamic>).map((el) => SettingModel.fromJson(el)),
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
  Future<List<SupportModel>> getSupports({
    required int limit,
    required int page,
    required String? keyword,
  }) async {
    try {
      final res = await dioClient.request(
        ApiUrls.supports,
        DioMethod.get,
        param: {
          "limit": limit,
          "page": page,
          "type": "help_center",
          'keyword': keyword,
        },
      );

      if (res.statusCode != 200) {
        throw ServerException(err: '', type: ServerExceptionType.systemError);
      }

      final dataParser = ApiResModel<List<SupportModel>>.fromJson(
        res.data,
        (rawJson) => List<SupportModel>.from(
          ((rawJson as Map<String, dynamic>)['supports'] as List<dynamic>).map(
            (el) => SupportModel.fromJson(el),
          ),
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
  Future<SupportModel> getSupportDetail({required int id}) async {
    try {
      final res = await dioClient.request(
        "${ApiUrls.supports}/$id",
        DioMethod.get,
      );

      if (res.statusCode != 200) {
        throw ServerException(err: '', type: ServerExceptionType.systemError);
      }

      final dataParser = ApiResModel<SupportModel>.fromJson(
        res.data,
        (rawJson) => SupportModel.fromJson(rawJson as Map<String, dynamic>),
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
}
