import 'package:app_smartedu_3220/common/entities/product/product_entity.dart';
import 'package:app_smartedu_3220/common/models/product/product/product_model.dart';
import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/errors/server_exception.dart';
import 'package:app_smartedu_3220/features/product/data/datasource/product_remote_datasource.dart';
import 'package:app_smartedu_3220/common/models/catalog/catalog_model.dart';
import 'package:app_smartedu_3220/common/entities/catalog/catalog_entity.dart';
import 'package:app_smartedu_3220/features/product/domain/repo/product_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ProductRepository)
class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDatasource productRemoteDatasource;

  ProductRepositoryImpl({required this.productRemoteDatasource});

  @override
  Future<Either<Failure, List<CatalogEntity>>> getAllCatalog({
    required int limit,
    required int page,
  }) async {
    try {
      final res = await productRemoteDatasource.getCatalogs(
        limit: limit,
        page: page,
      );
      return Right(res.map((item) => item.toEntity).toList());
    } on ServerException catch (e) {
      return Left(Failure(err: e.err, type: e.type));
    }
  }

  @override
  Future<Either<Failure, List<ProductEntity>>> getProductByCatalog({
    required int limit,
    required int page,
    required int catalogId,
    required String? keyword,
  }) async {
    try {
      final res = await productRemoteDatasource.getProductByCatalog(
        limit: limit,
        page: page,
        catalogId: catalogId,
        keyword: keyword,
      );
      return Right(res.map((item) => item.toEntity).toList());
    } on ServerException catch (e) {
      return Left(Failure(err: e.err, type: e.type));
    }
  }

  @override
  Future<Either<Failure, ProductEntity>> getProductDetail({
    required int id,
  }) async {
    try {
      final res = await productRemoteDatasource.getProductDetail(id: id);
      return Right(res.toEntity);
    } on ServerException catch (e) {
      return Left(Failure(err: e.err, type: e.type));
    }
  }
}
