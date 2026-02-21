// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrderModel _$OrderModelFromJson(Map<String, dynamic> json) => _OrderModel(
  id: (json['id'] as num?)?.toInt(),
  code: json['code'] as String?,
  staff: json['staff'] == null
      ? null
      : StaffModel.fromJson(json['staff'] as Map<String, dynamic>),
  customer: json['customer'] == null
      ? null
      : CustomerModel.fromJson(json['customer'] as Map<String, dynamic>),
  commissionAmount: (json['commission_amount'] as num?)?.toInt(),
  subTotal: (json['sub_total'] as num?)?.toInt(),
  total: (json['total'] as num?)?.toInt(),
  note: json['note'] as String?,
  cancellationReason: json['cancellation_reason'] as String?,
  status: json['status'] as String?,
  orderType: json['order_type'] as String?,
  paymentMethod: json['payment_method'] as String?,
  discountAmount: (json['discount_amount'] as num?)?.toInt(),
  orderDetails: (json['order_details'] as List<dynamic>?)
      ?.map((e) => OrderDetailModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  createdAt: json['created_at'] as String?,
);

Map<String, dynamic> _$OrderModelToJson(_OrderModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'staff': instance.staff,
      'customer': instance.customer,
      'commission_amount': instance.commissionAmount,
      'sub_total': instance.subTotal,
      'total': instance.total,
      'note': instance.note,
      'cancellation_reason': instance.cancellationReason,
      'status': instance.status,
      'order_type': instance.orderType,
      'payment_method': instance.paymentMethod,
      'discount_amount': instance.discountAmount,
      'order_details': instance.orderDetails,
      'created_at': instance.createdAt,
    };
