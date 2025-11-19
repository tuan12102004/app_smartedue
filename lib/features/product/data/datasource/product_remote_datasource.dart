import 'package:app_smartedu_3220/common/enums/dio_method.dart';
import 'package:app_smartedu_3220/common/enums/server_exception_type.dart';
import 'package:app_smartedu_3220/common/models/api_res_model.dart';
import 'package:app_smartedu_3220/common/models/product/product/product_model.dart';
import 'package:app_smartedu_3220/core/consts/api_urls.dart';
import 'package:app_smartedu_3220/core/errors/server_exception.dart';
import 'package:app_smartedu_3220/core/network/dio_client.dart';
import 'package:app_smartedu_3220/common/models/catalog/catalog_model.dart';
import 'package:injectable/injectable.dart';

abstract interface class ProductRemoteDatasource {
  Future<List<CatalogModel>> getCatalogs({
    required int limit,
    required int page,
  });

  Future<List<ProductModel>> getProductByCatalog({
    required int limit,
    required int page,
    required int catalogId,
    required String? keyword,
  });

  Future<ProductModel> getProductDetail({required int id});
}

@Injectable(as: ProductRemoteDatasource)
class ProductRemoteDatasourceImpl implements ProductRemoteDatasource {
  final DioClient dioClient;

  ProductRemoteDatasourceImpl({required this.dioClient});

  @override
  Future<List<CatalogModel>> getCatalogs({
    required int limit,
    required int page,
  }) async {
    try {
      final res = await dioClient.request(
        ApiUrls.catalog,
        DioMethod.get,
        param: {'limit': limit, 'page': page},
      );

      if (res.statusCode != 200) {
        throw ServerException(err: '', type: ServerExceptionType.systemError);
      }

      final dataParser = ApiResModel<List<CatalogModel>>.fromJson(
        res.data,
        (rawJson) => List<CatalogModel>.from(
          ((rawJson as Map<String, dynamic>)['product_catalogs']
                  as List<dynamic>)
              .map((el) => CatalogModel.fromJson(el)),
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
  Future<List<ProductModel>> getProductByCatalog({
    required int limit,
    required int page,
    required int catalogId,
    required String? keyword,
  }) async {
    try {
      final res = await dioClient.request(
        ApiUrls.productByCatalog,
        DioMethod.get,
        param: {
          'limit': limit,
          'page': page,
          'catalog_id': catalogId,
          'keyword': keyword,
        },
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

  @override
  Future<ProductModel> getProductDetail({required int id}) async {
    try {
      final res = await dioClient.request(
        "${ApiUrls.products}/$id",
        DioMethod.get,
      );

      if (res.statusCode != 200) {
        throw ServerException(err: '', type: ServerExceptionType.systemError);
      }

      final dataParser = ApiResModel<ProductModel>.fromJson(
        res.data,
        (rawJson) => ProductModel.fromJson(rawJson as Map<String, dynamic>),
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
