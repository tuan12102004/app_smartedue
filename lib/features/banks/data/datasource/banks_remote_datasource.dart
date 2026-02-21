import 'package:app_smartedu_3220/core/network/dio_client.dart';
import 'package:app_smartedu_3220/features/account/data/models/bank_model/bank_model.dart';

import '../../../../common/enums/dio_method.dart';
import '../../../../common/enums/server_exception_type.dart';
import '../../../../common/models/api_res_model/api_res_model.dart';
import '../../../../core/consts/api_urls.dart';
import '../../../../core/errors/server_exception.dart';

abstract interface class BanksRemoteDatasource {
  Future<List<BankModel>> getAllBanks({required int page, required int limit});
}
class BanksRemoteDatasourceIml implements BanksRemoteDatasource {
  final DioClient dioClient;
  BanksRemoteDatasourceIml({required this.dioClient});
  @override
  Future<List<BankModel>> getAllBanks(
      {required int page, required int limit}) async {
    try {
      final res = await dioClient.request(
        ApiUrls.banks,
        DioMethod.get,
        param: {
          'limit': limit,
          'page': page,
        },
      );
      if (res.statusCode != 200) {
        throw ServerException(err: '', type: ServerExceptionType.systemError);
      }
      final dataParSer = ApiResModel<List<BankModel>>.fromJson(
        res.data,
            (rawJson) =>
            List<BankModel>.from(
              (rawJson as List<dynamic>).map((el) =>
                  BankModel.fromJson(el)),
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