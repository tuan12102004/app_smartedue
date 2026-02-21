import 'package:app_smartedu_3220/core/errors/failure.dart';
import 'package:app_smartedu_3220/features/customer/domain/entites/customer_entity.dart';
import 'package:app_smartedu_3220/features/order/domain/entities/order_detail_entity.dart';
import 'package:app_smartedu_3220/features/order/domain/entities/order_entity.dart';
import 'package:dartz/dartz.dart';

abstract interface class OrderRepository {
  Future<Either<Failure, List<OrderEntity>>> getAllOrder({
    required int page,
    required int limit,
    required String orderType,
  });
  Future<Either<Failure, List<OrderDetailEntity>>> getDetailOrder({required int id});
  Future<Either<Failure, List<OrderDetailEntity>>> addOrder({required String note, required CustomerEntity id,
  });
}
