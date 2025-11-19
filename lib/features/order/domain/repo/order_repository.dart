import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/features/order/domain/entities/cart_item.dart';
import 'package:app_smartedu_3220/features/order/domain/entities/order_entity.dart';
import 'package:dartz/dartz.dart';

abstract interface class OrderRepository {
  Future<Either<Failure, List<OrderEntity>>> getOrderList({
    required int page,
    required int limit,
    required List<String>? status,
    required String? keyword,
  });

  Future<Either<Failure, OrderEntity>> getOrderDetail({
    required int id,
  });

  Future<Either<Failure, bool>> addNewOrder({
    required int idCustomer,
    required List<CartItem> cartItems,
  });
}