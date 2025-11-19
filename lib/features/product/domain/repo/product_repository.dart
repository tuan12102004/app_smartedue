import 'package:app_smartedu_3220/common/entities/product/product_entity.dart';
import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/common/entities/catalog/catalog_entity.dart';
import 'package:dartz/dartz.dart';

abstract interface class ProductRepository {
  Future<Either<Failure, List<CatalogEntity>>> getAllCatalog({
    required int limit,
    required int page,
  });

  Future<Either<Failure, List<ProductEntity>>> getProductByCatalog({
    required int limit,
    required int page,
    required int catalogId,
    required String? keyword,
  });

  Future<Either<Failure, ProductEntity>> getProductDetail({
    required int id,
  });
}
