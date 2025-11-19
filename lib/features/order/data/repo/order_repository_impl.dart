import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/core/errors/server_exception.dart';
import 'package:app_smartedu_3220/features/order/data/datasource/order_remote_datasource.dart';
import 'package:app_smartedu_3220/features/order/data/models/order/order_model.dart';
import 'package:app_smartedu_3220/features/order/domain/entities/cart_item.dart';
import 'package:app_smartedu_3220/features/order/domain/entities/order_entity.dart';
import 'package:app_smartedu_3220/features/order/domain/repo/order_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: OrderRepository)
class OrderRepositoryImpl implements OrderRepository {
  final OrderRemoteDatasource orderRemoteDatasource;

  OrderRepositoryImpl({required this.orderRemoteDatasource});

  @override
  Future<Either<Failure, List<OrderEntity>>> getOrderList({
    required int page,
    required int limit,
    required List<String>? status,
    required String? keyword,
  }) async {
    try {
      final res = await orderRemoteDatasource.getOrderList(
        page: page,
        limit: limit,
        status: status,
        keyword: keyword,
      );
      return Right(res.map((item) => item.toEntity).toList());
    } on ServerException catch (e) {
      return Left(Failure(err: e.err, type: e.type));
    }
  }

  @override
  Future<Either<Failure, OrderEntity>> getOrderDetail({required int id}) async {
    try {
      final res = await orderRemoteDatasource.getOrderDetail(id: id);
      return Right(res.toEntity);
    } on ServerException catch (e) {
      return Left(Failure(err: e.err, type: e.type));
    }
  }

  @override
  Future<Either<Failure, bool>> addNewOrder({required int idCustomer, required List<CartItem> cartItems})async {
    try {
      final res = await orderRemoteDatasource.addNewOrder(idCustomer: idCustomer, cartItems: cartItems);
      return Right(res);
    } on ServerException catch (e) {
      return Left(Failure(err: e.err, type: e.type));
    }
  }
}
