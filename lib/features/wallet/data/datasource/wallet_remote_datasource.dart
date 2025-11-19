import 'package:app_smartedu_3220/common/enums/dio_method.dart';
import 'package:app_smartedu_3220/common/enums/server_exception_type.dart';
import 'package:app_smartedu_3220/common/models/api_res_model.dart';
import 'package:app_smartedu_3220/core/consts/api_urls.dart';
import 'package:app_smartedu_3220/core/errors/server_exception.dart';
import 'package:app_smartedu_3220/core/network/dio_client.dart';
import 'package:app_smartedu_3220/features/account/data/models/profile/bank/bank_model.dart';
import 'package:app_smartedu_3220/features/wallet/data/models/balance/balance_model.dart';
import 'package:app_smartedu_3220/features/wallet/data/models/transaction/transaction_model.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

abstract interface class WalletRemoteDatasource {
  Future<List<BankModel>> getAllBanks();

  Future<BalanceModel> getBalance();

  Future<List<TransactionModel>> getListTransactions({
    required int? page,
    required int? limit,
    required String? startDate,
    required String? endDate,
    required String? type,
  });

  Future<bool> requestWithdraw({
    required double amount,
    required int bankId,
    required String bankAccountNumber,
  });
}

@Injectable(as: WalletRemoteDatasource)
class WalletRemoteDatasourceImpl implements WalletRemoteDatasource {
  final DioClient dioClient;

  WalletRemoteDatasourceImpl({required this.dioClient});

  @override
  Future<List<BankModel>> getAllBanks() async {
    try {
      final res = await dioClient.request(ApiUrls.banks, DioMethod.get);

      if (res.statusCode != 200) {
        throw ServerException(err: '', type: ServerExceptionType.systemError);
      }

      final dataParser = ApiResModel<List<BankModel>>.fromJson(
        res.data,
        (rawJson) => List<BankModel>.from(
          (rawJson as List<dynamic>).map((el) => BankModel.fromJson(el)),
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
  Future<BalanceModel> getBalance() async {
    try {
      final res = await dioClient.request(ApiUrls.balance, DioMethod.get);

      if (res.statusCode != 200) {
        throw ServerException(err: '', type: ServerExceptionType.systemError);
      }

      final dataParser = ApiResModel<BalanceModel>.fromJson(
        res.data,
        (rawJson) => BalanceModel.fromJson(rawJson as Map<String, dynamic>),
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
  Future<List<TransactionModel>> getListTransactions({
    required int? page,
    required int? limit,
    required String? startDate,
    required String? endDate,
    required String? type,
  }) async {
    try {
      final res = await dioClient.request(
        ApiUrls.transactions,
        DioMethod.get,
        param: {
          'limit': limit,
          'page': page,
          if (startDate != null) 'start_date': startDate,
          if (endDate != null) 'end_date': endDate,
          if (type != null) 'type': type,
        },
      );

      if (res.statusCode != 200) {
        throw ServerException(err: '', type: ServerExceptionType.systemError);
      }

      final dataParser = ApiResModel<List<TransactionModel>>.fromJson(
        res.data,
        (rawJson) => List<TransactionModel>.from(
          ((rawJson as Map<String, dynamic>)['transactions'] as List<dynamic>)
              .map((el) => TransactionModel.fromJson(el)),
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
  Future<bool> requestWithdraw({
    required double amount,
    required int bankId,
    required String bankAccountNumber,
  }) async {
    try {
      FormData formData = FormData();
      formData.fields.add(MapEntry('bank_account_number', bankAccountNumber));
      formData.fields.add(MapEntry('bank_id', bankId.toString()));
      formData.fields.add(MapEntry('amount', amount.toString()));

      final res = await dioClient.request(
        ApiUrls.withdraw,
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
