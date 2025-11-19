import 'package:app_smartedu_3220/features/order/data/models/customer_info/customer_info_model.dart';
import 'package:app_smartedu_3220/features/order/data/models/order_detail/order_detail_model.dart';
import 'package:app_smartedu_3220/features/order/data/models/id_name/id_name_model.dart';
import 'package:app_smartedu_3220/features/order/domain/entities/order_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_model.freezed.dart';
part 'order_model.g.dart';

@freezed
sealed class OrderModel with _$OrderModel {
  factory OrderModel({
    required int? id,
    required String? code,
    required IdNameModel? staff,
    required CustomerInfoModel? customer,
    required double? commissionAmount,
    required double? subTotal,
    required double? total,
    required String? note,
    required String? cancellationReason,
    required String? status,
    required String? orderType,
    required String? paymentMethod,
    required double? shippingFee,
    required double? discountAmount,
    required List<OrderDetailModel>? orderDetails,
    required String? createdAt,
  }) = _OrderModel;

  factory OrderModel.fromJson(Map<String, dynamic> json) =>
      _$OrderModelFromJson(json);
}

extension OrderModelX on OrderModel {
  OrderEntity get toEntity => OrderEntity(
    id: id,
    code: code,
    staff: staff?.toEntity,
    customer: customer?.toEntity,
    commissionAmount: commissionAmount,
    subTotal: subTotal,
    total: total,
    note: note,
    cancellationReason: cancellationReason,
    status: status,
    orderType: orderType,
    paymentMethod: paymentMethod,
    shippingFee: shippingFee,
    discountAmount: discountAmount,
    orderDetails: orderDetails?.map((item) => item.toEntity).toList(),
    createdAt: createdAt,
  );
}
