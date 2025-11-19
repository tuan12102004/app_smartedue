import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/common/entities/product/product_entity.dart';
import 'package:app_smartedu_3220/features/home/domain/repos/home_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetProductFeaturedUsecase
    implements Usecase<List<ProductEntity>, NoParam> {
  final HomeRepository homeRepository;

  GetProductFeaturedUsecase({required this.homeRepository});

  @override
  Future<Either<Failure, List<ProductEntity>>> call(NoParam param) async {
    return await homeRepository.getProductFeatured();
  }
}
