import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../entites/customer_entity.dart';
import '../reps/customer_repository.dart';

class GetDetailCustomerParam {
  final int id;

  GetDetailCustomerParam({required this.id});
}

@injectable
class GetDetailCustomerUsecase
    implements Usecase<CustomerEntity, GetDetailCustomerParam> {
  final CustomerRepository customerRepository;

  GetDetailCustomerUsecase({required this.customerRepository});

  @override
  Future<Either<Failure, CustomerEntity>> call(
    GetDetailCustomerParam param,
  ) async {
    return customerRepository.getDetailCustomer(id: param.id);
  }
}
