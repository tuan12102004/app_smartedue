import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/order/domain/entities/order_entity.dart';
import 'package:app_smartedu_3220/features/order/domain/repo/order_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetOrderDetailUsecase implements Usecase<OrderEntity, int> {
  final OrderRepository orderRepository;

  GetOrderDetailUsecase({required this.orderRepository});

  @override
  Future<Either<Failure, OrderEntity>> call(int param) async {
    return orderRepository.getOrderDetail(id: param);
  }
}
