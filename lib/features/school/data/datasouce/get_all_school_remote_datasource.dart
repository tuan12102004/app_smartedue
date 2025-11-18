import 'package:app_smartedu_3220/common/enums/dio_method.dart';
import 'package:app_smartedu_3220/core/consts/api_urls.dart';
import 'package:app_smartedu_3220/core/errors/server_exception.dart';
import 'package:app_smartedu_3220/core/network/dio_client.dart';
import 'package:app_smartedu_3220/features/school/data/models/school_model.dart';

import '../../../../common/enums/server_exception_type.dart';
import 'package:injectable/injectable.dart';

abstract interface class GetAllSchoolRemoteDatasource {
  Future<List<SchoolModel>> getAllSchool({required int page, required int limit});
}

@LazySingleton(as: GetAllSchoolRemoteDatasource)
class GetAllSchoolRemoteDatasourceIml implements GetAllSchoolRemoteDatasource {
  final DioClient dioClient;

  GetAllSchoolRemoteDatasourceIml({required this.dioClient});

  @override
  Future<List<SchoolModel>> getAllSchool({
    required int page,
    required int limit,
  }) async {
    try {
      final res = await dioClient.request(
        ApiUrls.getAllSchool,
        DioMethod.get,
        param: {'page': page, 'limit': limit},
      );
      if (res.statusCode != 200) {
        throw ServerException(err: '', type: ServerExceptionType.systemError);
      }
      final rawData = res.data['data'] as List<dynamic>;
      final areas = rawData.map((e) => SchoolModel.fromJson(e)).toList();
      return areas ;
    } on ServerException {
      rethrow;
    } catch (e) {
      throw (ServerException(err: e.toString()));
    }
  }
}
