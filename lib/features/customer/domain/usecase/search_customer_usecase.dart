import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/customer/domain/entites/customer_entity.dart';
import 'package:app_smartedu_3220/features/customer/domain/reps/customer_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class SearchCustomerUsecase implements Usecase<CustomerEntity, String> {
  final CustomerRepository customerRepository;

  SearchCustomerUsecase({required this.customerRepository});

  @override
  Future<Either<Failure, CustomerEntity>> call(String phone) async {
    return customerRepository.searchCustomer(phone: phone);
  }
}
