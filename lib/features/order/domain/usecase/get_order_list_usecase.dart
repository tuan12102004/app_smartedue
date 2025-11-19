import 'package:app_smartedu_3220/common/models/param/paginator_param.dart';
import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/order/domain/entities/order_entity.dart';
import 'package:app_smartedu_3220/features/order/domain/repo/order_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetOrderListUsecase
    implements Usecase<List<OrderEntity>, PaginatorParam<GetOrderListParam>> {
  final OrderRepository orderRepository;

  GetOrderListUsecase({required this.orderRepository});

  @override
  Future<Either<Failure, List<OrderEntity>>> call(
    PaginatorParam<GetOrderListParam> param,
  ) async {
    return orderRepository.getOrderList(
      page: param.page,
      limit: param.limit,
      status: param.param?.status,
      keyword: param.param?.keyword,
    );
  }
}

class GetOrderListParam {
  final List<String>? status;
  final String? keyword;

  GetOrderListParam({required this.status, required this.keyword});
}
