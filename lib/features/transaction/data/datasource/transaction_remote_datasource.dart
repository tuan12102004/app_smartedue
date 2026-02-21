import 'package:app_smartedu_3220/core/network/dio_client.dart';
import 'package:app_smartedu_3220/features/transaction/data/models/transaction_model.dart';
import 'package:injectable/injectable.dart';

import '../../../../common/enums/dio_method.dart';
import '../../../../common/enums/server_exception_type.dart';
import '../../../../common/models/api_res_model/api_res_model.dart';
import '../../../../core/consts/api_urls.dart';
import '../../../../core/errors/server_exception.dart';

abstract interface class TransactionRemoteDatasource {
  Future<List<TransactionModel>> getAllTransaction({
    required int limit,
    required int page,
    required DateTime? startDate,
    required DateTime? endDate,
  });
}

@LazySingleton(as: TransactionRemoteDatasource)
class TransactionRemoteDatasourceIml implements TransactionRemoteDatasource {
  final DioClient dioClient;

  TransactionRemoteDatasourceIml({required this.dioClient});

  @override
  Future<List<TransactionModel>> getAllTransaction({
    required int limit,
    required int page,
    required DateTime? startDate,
    required DateTime? endDate,
  }) async {
    try {
      final res = await dioClient.request(
        ApiUrls.transactions,
        DioMethod.get,
        param: {
          'limit': limit,
          'page': page,
          if(startDate != null) "start_date" : startDate,
          if(endDate != null) "end_date": endDate,
        },
      );
      if (res.statusCode != 200) {
        throw ServerException(err: '', type: ServerExceptionType.systemError);
      }
      final dataParSer = ApiResModel<List<TransactionModel>>.fromJson(
        res.data,
        (rawJson) => List<TransactionModel>.from(
          (rawJson as List<dynamic>).map((el) => TransactionModel.fromJson(el)),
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
