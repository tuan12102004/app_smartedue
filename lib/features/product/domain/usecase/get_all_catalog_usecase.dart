import 'package:app_smartedu_3220/common/models/param/paginator_param.dart';
import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/common/entities/catalog/catalog_entity.dart';
import 'package:app_smartedu_3220/features/product/domain/repo/product_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetAllCatalogUsecase
    implements Usecase<List<CatalogEntity>, PaginatorParam<NoParam>> {
  final ProductRepository productRepository;

  GetAllCatalogUsecase({required this.productRepository});

  @override
  Future<Either<Failure, List<CatalogEntity>>> call(
    PaginatorParam<NoParam> param,
  ) async {
    return await productRepository.getAllCatalog(
      limit: param.limit,
      page: param.page,
    );
  }
}
