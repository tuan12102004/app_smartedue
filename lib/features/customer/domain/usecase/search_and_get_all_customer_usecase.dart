import 'package:app_smartedu_3220/common/models/param/paginator_param.dart';
import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/customer/domain/entites/customer_entity.dart';
import 'package:app_smartedu_3220/features/customer/domain/reps/customer_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class SearchAndGetAllCustomerUsecase
    implements
        Usecase<
          List<CustomerEntity>,
          PaginatorParam<SearchAndGetAllCustomerParams>
        > {
  final CustomerRepository customerRepository;
  SearchAndGetAllCustomerUsecase({required this.customerRepository});

  @override
  Future<Either<Failure, List<CustomerEntity>>> call(
    PaginatorParam<SearchAndGetAllCustomerParams> param,
  ) async {
    return await customerRepository.searchAndGetAllCustomer(
      page: param.page,
      limit: param.limit,
      status: param.param!.status,
      query: param.param!.keyword,
    );
  }
}

class SearchAndGetAllCustomerParams {
  final int status;
  final String? keyword;
  SearchAndGetAllCustomerParams({required this.status, required this.keyword});
}
