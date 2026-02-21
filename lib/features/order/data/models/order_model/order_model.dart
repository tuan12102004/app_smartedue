import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../customer/data/models/customer_model/customer_model.dart';
import '../../../domain/entities/order_entity.dart';
import '../order_detail_model/order_detail_model.dart';
import '../staff_model/staff_model.dart';


part 'order_model.freezed.dart';
part 'order_model.g.dart';

@freezed
sealed class OrderModel with _$OrderModel {
  const factory OrderModel({
    int? id,
    String? code,
    StaffModel? staff,
    CustomerModel? customer,
    @JsonKey(name: 'commission_amount') int? commissionAmount,
    @JsonKey(name: 'sub_total') int? subTotal,
    int? total,
    String? note,
    @JsonKey(name: 'cancellation_reason') String? cancellationReason,
    String? status,
    @JsonKey(name: 'order_type') String? orderType,
    @JsonKey(name: 'payment_method') String? paymentMethod,
    @JsonKey(name: 'discount_amount') int? discountAmount,
    @JsonKey(name: 'order_details') List<OrderDetailModel>? orderDetails,
    @JsonKey(name: 'created_at') String? createdAt,
  }) = _OrderModel;

  factory OrderModel.fromJson(Map<String, dynamic> json) => _$OrderModelFromJson(json);
}

extension OrderModelExt on OrderModel {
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
    discountAmount: discountAmount,
    orderDetails: orderDetails?.map((e) => e.toEntity).toList(),
    createdAt: createdAt != null ? DateTime.tryParse(createdAt!) : null,
  );
}
