import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../entites/customer_entity.dart';
import '../reps/customer_repository.dart';

@injectable
class GetDetailCustomerUsecase implements Usecase<CustomerEntity, int> {
  final CustomerRepository customerRepository;

  GetDetailCustomerUsecase({required this.customerRepository});

  @override
  Future<Either<Failure, CustomerEntity>> call(int id) async {
    return customerRepository.getDetailCustomer(id: id);
  }
}
