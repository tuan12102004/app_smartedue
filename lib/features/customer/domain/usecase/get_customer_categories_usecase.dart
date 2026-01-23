import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/customer/domain/entites/customer_category_entity.dart';
import 'package:app_smartedu_3220/features/customer/domain/reps/customer_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetCustomerCategoriesUsecase
    implements Usecase<List<CustomerCategoryEntity>, NoParam> {
  final CustomerRepository customerRepository;

  GetCustomerCategoriesUsecase({required this.customerRepository});

  @override
  Future<Either<Failure, List<CustomerCategoryEntity>>> call(
    NoParam param,
  ) async {
    return customerRepository.getCustomerCategories();
  }
}
