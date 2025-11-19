import 'package:app_smartedu_3220/common/entities/product/product_entity.dart';
import 'package:app_smartedu_3220/common/models/param/paginator_param.dart';
import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/product/domain/repo/product_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetProductByCatalogUsecase
    implements
        Usecase<List<ProductEntity>, PaginatorParam<GetProductByCatalogParam>> {
  final ProductRepository productRepository;

  GetProductByCatalogUsecase({required this.productRepository});

  @override
  Future<Either<Failure, List<ProductEntity>>> call(
    PaginatorParam<GetProductByCatalogParam> param,
  ) async {
    return await productRepository.getProductByCatalog(
      limit: param.limit,
      page: param.page,
      catalogId: param.param!.cataId,
      keyword: param.param!.keyword,
    );
  }
}

class GetProductByCatalogParam {
  final int cataId;
  final String? keyword;

  GetProductByCatalogParam({required this.cataId, required this.keyword});
}
