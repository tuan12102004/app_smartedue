import 'package:app_smartedu_3220/common/enums/dio_method.dart';
import 'package:app_smartedu_3220/common/enums/server_exception_type.dart';
import 'package:app_smartedu_3220/common/models/api_res_model.dart';
import 'package:app_smartedu_3220/common/models/product/product/product_model.dart';
import 'package:app_smartedu_3220/core/consts/api_urls.dart';
import 'package:app_smartedu_3220/core/errors/server_exception.dart';
import 'package:app_smartedu_3220/core/network/dio_client.dart';
import 'package:app_smartedu_3220/features/home/data/models/slider/slider/slider_model.dart';
import 'package:app_smartedu_3220/features/home/data/models/statistic/statistic/statistic_model.dart';
import 'package:injectable/injectable.dart';

abstract interface class HomeRemoteDatasource {
  Future<SliderModel> getSliders();

  Future<StatisticModel> getStatistic();

  Future<List<ProductModel>> getProductFeatured();
}

@Injectable(as: HomeRemoteDatasource)
class HomeRemoteDatasourceImpl implements HomeRemoteDatasource {
  final DioClient dioClient;

  HomeRemoteDatasourceImpl({required this.dioClient});

  @override
  Future<SliderModel> getSliders() async {
    try {
      final res = await dioClient.request(ApiUrls.sliders, DioMethod.get);

      if (res.statusCode != 200) {
        throw ServerException(err: '', type: ServerExceptionType.systemError);
      }

      final dataParser = ApiResModel<List<SliderModel>>.fromJson(
        res.data,
        (rawJson) => List<SliderModel>.from(
          (rawJson as List<dynamic>).map((el) => SliderModel.fromJson(el)),
        ),
      );

      SliderModel result;
      if (dataParser.data != null && dataParser.data!.isNotEmpty) {
        result = dataParser.data!.firstWhere(
          (slider) =>
              slider.plainKey != null && slider.plainKey!.contains("home"),
        );
      } else {
        return SliderModel(
          id: null,
          name: null,
          desc: null,
          plainKey: null,
          items: [],
        );
      }

      return result;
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
  Future<StatisticModel> getStatistic() async {
    try {
      final res = await dioClient.request(ApiUrls.statistics, DioMethod.get);

      if (res.statusCode != 200) {
        throw ServerException(err: '', type: ServerExceptionType.systemError);
      }

      final dataParser = ApiResModel<StatisticModel>.fromJson(
        res.data,
        (rawJson) => StatisticModel.fromJson(rawJson as Map<String, dynamic>),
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
  Future<List<ProductModel>> getProductFeatured() async {
    try {
      final res = await dioClient.request(
        ApiUrls.productFeatured,
        DioMethod.get,
      );

      if (res.statusCode != 200) {
        throw ServerException(err: '', type: ServerExceptionType.systemError);
      }

      final dataParser = ApiResModel<List<ProductModel>>.fromJson(
        res.data,
        (rawJson) => List<ProductModel>.from(
          ((rawJson as Map<String, dynamic>)['products'] as List<dynamic>).map(
            (el) => ProductModel.fromJson(el),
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
}
