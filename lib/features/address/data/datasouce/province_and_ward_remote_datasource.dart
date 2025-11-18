import 'package:app_smartedu_3220/common/enums/dio_method.dart';
import 'package:app_smartedu_3220/core/consts/api_urls.dart';
import 'package:app_smartedu_3220/core/errors/server_exception.dart';
import 'package:app_smartedu_3220/core/network/dio_client.dart';
import 'package:app_smartedu_3220/features/address/data/models/province_model/province_model.dart';
import 'package:app_smartedu_3220/features/address/data/models/ward_model/ward_model.dart';
import '../../../../common/enums/server_exception_type.dart';
import '../../../../common/models/api_res_model/api_res_model.dart';
import 'package:injectable/injectable.dart';

abstract interface class ProvinceAndWardRemoteDatasource {
  Future<List<ProvinceModel>> getAllProvince();

  Future<List<WardModel>> getAllWard({required int provinceId});
}

@LazySingleton(as: ProvinceAndWardRemoteDatasource)
class ProvinceAndWardRemoteDatasourceIml
    implements ProvinceAndWardRemoteDatasource {
  final DioClient dioClient;

  ProvinceAndWardRemoteDatasourceIml({required this.dioClient});

  @override
  Future<List<ProvinceModel>> getAllProvince() async {
    try {
      final res = await dioClient.request(
        ApiUrls.getAllProvinces,
        DioMethod.get,
      );
      if (res.statusCode != 200) {
        throw ServerException(err: '', type: ServerExceptionType.systemError);
      }
      final dataParSer = ApiResModel<List<ProvinceModel>>.fromJson(
        res.data,
        (rawJson) => List<ProvinceModel>.from(
          (rawJson as List<dynamic>).map((el) => ProvinceModel.fromJson(el)),
        ).toList(),
      );
      return dataParSer.data ?? [];
    } on ServerException {
      rethrow;
    } catch (e) {
      throw (ServerException(err: e.toString()));
    }
  }

  @override
  Future<List<WardModel>> getAllWard({required int provinceId}) async {
    try {
      final res = await dioClient.request(
        '${ApiUrls.getAllWards}/$provinceId',
        DioMethod.get,
      );
      if (res.statusCode != 200) {
        throw ServerException(err: '', type: ServerExceptionType.systemError);
      }
      final dataParSer = ApiResModel<List<WardModel>>.fromJson(
        res.data,
        (rawJson) => List<WardModel>.from(
          (rawJson as List<dynamic>).map((el) => WardModel.fromJson(el)),
        ).toList(),
      );
      return dataParSer.data ?? [];
    } on ServerException {
      rethrow;
    } catch (e) {
      throw (ServerException(err: e.toString()));
    }
  }
}
