import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/usecase/usecase.dart';
import 'package:app_smartedu_3220/features/order/domain/entities/cart_item.dart';
import 'package:app_smartedu_3220/features/order/domain/repo/order_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class AddNewOrderUsecase implements Usecase<bool, AddNewOrderParams> {
  final OrderRepository orderRepository;

  AddNewOrderUsecase({required this.orderRepository});

  @override
  Future<Either<Failure, bool>> call(AddNewOrderParams param) async {
    return orderRepository.addNewOrder(
      idCustomer: param.idCustomer,
      cartItems: param.cartItems,
    );
  }
}

class AddNewOrderParams {
  final int idCustomer;
  final List<CartItem> cartItems;

  AddNewOrderParams({required this.idCustomer, required this.cartItems});
}
