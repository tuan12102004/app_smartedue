import 'package:app_smartedu_3220/features/order/domain/entities/customer_info_entity.dart';
import 'package:app_smartedu_3220/features/order/domain/entities/order_detail_entity.dart';
import 'package:app_smartedu_3220/features/order/domain/entities/id_name_entity.dart';

class OrderEntity {
  final int? id;
  final String? code;
  final IdNameEntity? staff;
  final CustomerInfoEntity? customer;
  final double? commissionAmount;
  final double? subTotal;
  final double? total;
  final String? note;
  final String? cancellationReason;
  final String? status;
  final String? orderType;
  final String? paymentMethod;
  final double? shippingFee;
  final double? discountAmount;
  final List<OrderDetailEntity>? orderDetails;
  final String? createdAt;

  OrderEntity({
    required this.id,
    required this.code,
    required this.staff,
    required this.customer,
    required this.commissionAmount,
    required this.subTotal,
    required this.total,
    required this.note,
    required this.cancellationReason,
    required this.status,
    required this.orderType,
    required this.paymentMethod,
    required this.shippingFee,
    required this.discountAmount,
    required this.orderDetails,
    required this.createdAt,
  });
}
