import 'package:app_smartedu_3220/common/entities/product/product_entity.dart';
import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/product/domain/repo/product_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetProductDetailUsecase implements Usecase<ProductEntity, int> {
  final ProductRepository productRepository;

  GetProductDetailUsecase({required this.productRepository});

  @override
  Future<Either<Failure, ProductEntity>> call(int param) async {
    return await productRepository.getProductDetail(id: param);
  }
}
