// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrderModel {

 int? get id; String? get code; StaffModel? get staff; CustomerModel? get customer;@JsonKey(name: 'commission_amount') int? get commissionAmount;@JsonKey(name: 'sub_total') int? get subTotal; int? get total; String? get note;@JsonKey(name: 'cancellation_reason') String? get cancellationReason; String? get status;@JsonKey(name: 'order_type') String? get orderType;@JsonKey(name: 'payment_method') String? get paymentMethod;@JsonKey(name: 'discount_amount') int? get discountAmount;@JsonKey(name: 'order_details') List<OrderDetailModel>? get orderDetails;@JsonKey(name: 'created_at') String? get createdAt;
/// Create a copy of OrderModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderModelCopyWith<OrderModel> get copyWith => _$OrderModelCopyWithImpl<OrderModel>(this as OrderModel, _$identity);

  /// Serializes this OrderModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderModel&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.staff, staff) || other.staff == staff)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.commissionAmount, commissionAmount) || other.commissionAmount == commissionAmount)&&(identical(other.subTotal, subTotal) || other.subTotal == subTotal)&&(identical(other.total, total) || other.total == total)&&(identical(other.note, note) || other.note == note)&&(identical(other.cancellationReason, cancellationReason) || other.cancellationReason == cancellationReason)&&(identical(other.status, status) || other.status == status)&&(identical(other.orderType, orderType) || other.orderType == orderType)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.discountAmount, discountAmount) || other.discountAmount == discountAmount)&&const DeepCollectionEquality().equals(other.orderDetails, orderDetails)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,code,staff,customer,commissionAmount,subTotal,total,note,cancellationReason,status,orderType,paymentMethod,discountAmount,const DeepCollectionEquality().hash(orderDetails),createdAt);

@override
String toString() {
  return 'OrderModel(id: $id, code: $code, staff: $staff, customer: $customer, commissionAmount: $commissionAmount, subTotal: $subTotal, total: $total, note: $note, cancellationReason: $cancellationReason, status: $status, orderType: $orderType, paymentMethod: $paymentMethod, discountAmount: $discountAmount, orderDetails: $orderDetails, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $OrderModelCopyWith<$Res>  {
  factory $OrderModelCopyWith(OrderModel value, $Res Function(OrderModel) _then) = _$OrderModelCopyWithImpl;
@useResult
$Res call({
 int? id, String? code, StaffModel? staff, CustomerModel? customer,@JsonKey(name: 'commission_amount') int? commissionAmount,@JsonKey(name: 'sub_total') int? subTotal, int? total, String? note,@JsonKey(name: 'cancellation_reason') String? cancellationReason, String? status,@JsonKey(name: 'order_type') String? orderType,@JsonKey(name: 'payment_method') String? paymentMethod,@JsonKey(name: 'discount_amount') int? discountAmount,@JsonKey(name: 'order_details') List<OrderDetailModel>? orderDetails,@JsonKey(name: 'created_at') String? createdAt
});


$StaffModelCopyWith<$Res>? get staff;$CustomerModelCopyWith<$Res>? get customer;

}
/// @nodoc
class _$OrderModelCopyWithImpl<$Res>
    implements $OrderModelCopyWith<$Res> {
  _$OrderModelCopyWithImpl(this._self, this._then);

  final OrderModel _self;
  final $Res Function(OrderModel) _then;

/// Create a copy of OrderModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? code = freezed,Object? staff = freezed,Object? customer = freezed,Object? commissionAmount = freezed,Object? subTotal = freezed,Object? total = freezed,Object? note = freezed,Object? cancellationReason = freezed,Object? status = freezed,Object? orderType = freezed,Object? paymentMethod = freezed,Object? discountAmount = freezed,Object? orderDetails = freezed,Object? createdAt = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,staff: freezed == staff ? _self.staff : staff // ignore: cast_nullable_to_non_nullable
as StaffModel?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as CustomerModel?,commissionAmount: freezed == commissionAmount ? _self.commissionAmount : commissionAmount // ignore: cast_nullable_to_non_nullable
as int?,subTotal: freezed == subTotal ? _self.subTotal : subTotal // ignore: cast_nullable_to_non_nullable
as int?,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,cancellationReason: freezed == cancellationReason ? _self.cancellationReason : cancellationReason // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,orderType: freezed == orderType ? _self.orderType : orderType // ignore: cast_nullable_to_non_nullable
as String?,paymentMethod: freezed == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as String?,discountAmount: freezed == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as int?,orderDetails: freezed == orderDetails ? _self.orderDetails : orderDetails // ignore: cast_nullable_to_non_nullable
as List<OrderDetailModel>?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of OrderModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StaffModelCopyWith<$Res>? get staff {
    if (_self.staff == null) {
    return null;
  }

  return $StaffModelCopyWith<$Res>(_self.staff!, (value) {
    return _then(_self.copyWith(staff: value));
  });
}/// Create a copy of OrderModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CustomerModelCopyWith<$Res>? get customer {
    if (_self.customer == null) {
    return null;
  }

  return $CustomerModelCopyWith<$Res>(_self.customer!, (value) {
    return _then(_self.copyWith(customer: value));
  });
}
}


/// Adds pattern-matching-related methods to [OrderModel].
extension OrderModelPatterns on OrderModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderModel value)  $default,){
final _that = this;
switch (_that) {
case _OrderModel():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderModel value)?  $default,){
final _that = this;
switch (_that) {
case _OrderModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  String? code,  StaffModel? staff,  CustomerModel? customer, @JsonKey(name: 'commission_amount')  int? commissionAmount, @JsonKey(name: 'sub_total')  int? subTotal,  int? total,  String? note, @JsonKey(name: 'cancellation_reason')  String? cancellationReason,  String? status, @JsonKey(name: 'order_type')  String? orderType, @JsonKey(name: 'payment_method')  String? paymentMethod, @JsonKey(name: 'discount_amount')  int? discountAmount, @JsonKey(name: 'order_details')  List<OrderDetailModel>? orderDetails, @JsonKey(name: 'created_at')  String? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderModel() when $default != null:
return $default(_that.id,_that.code,_that.staff,_that.customer,_that.commissionAmount,_that.subTotal,_that.total,_that.note,_that.cancellationReason,_that.status,_that.orderType,_that.paymentMethod,_that.discountAmount,_that.orderDetails,_that.createdAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  String? code,  StaffModel? staff,  CustomerModel? customer, @JsonKey(name: 'commission_amount')  int? commissionAmount, @JsonKey(name: 'sub_total')  int? subTotal,  int? total,  String? note, @JsonKey(name: 'cancellation_reason')  String? cancellationReason,  String? status, @JsonKey(name: 'order_type')  String? orderType, @JsonKey(name: 'payment_method')  String? paymentMethod, @JsonKey(name: 'discount_amount')  int? discountAmount, @JsonKey(name: 'order_details')  List<OrderDetailModel>? orderDetails, @JsonKey(name: 'created_at')  String? createdAt)  $default,) {final _that = this;
switch (_that) {
case _OrderModel():
return $default(_that.id,_that.code,_that.staff,_that.customer,_that.commissionAmount,_that.subTotal,_that.total,_that.note,_that.cancellationReason,_that.status,_that.orderType,_that.paymentMethod,_that.discountAmount,_that.orderDetails,_that.createdAt);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  String? code,  StaffModel? staff,  CustomerModel? customer, @JsonKey(name: 'commission_amount')  int? commissionAmount, @JsonKey(name: 'sub_total')  int? subTotal,  int? total,  String? note, @JsonKey(name: 'cancellation_reason')  String? cancellationReason,  String? status, @JsonKey(name: 'order_type')  String? orderType, @JsonKey(name: 'payment_method')  String? paymentMethod, @JsonKey(name: 'discount_amount')  int? discountAmount, @JsonKey(name: 'order_details')  List<OrderDetailModel>? orderDetails, @JsonKey(name: 'created_at')  String? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _OrderModel() when $default != null:
return $default(_that.id,_that.code,_that.staff,_that.customer,_that.commissionAmount,_that.subTotal,_that.total,_that.note,_that.cancellationReason,_that.status,_that.orderType,_that.paymentMethod,_that.discountAmount,_that.orderDetails,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderModel implements OrderModel {
  const _OrderModel({this.id, this.code, this.staff, this.customer, @JsonKey(name: 'commission_amount') this.commissionAmount, @JsonKey(name: 'sub_total') this.subTotal, this.total, this.note, @JsonKey(name: 'cancellation_reason') this.cancellationReason, this.status, @JsonKey(name: 'order_type') this.orderType, @JsonKey(name: 'payment_method') this.paymentMethod, @JsonKey(name: 'discount_amount') this.discountAmount, @JsonKey(name: 'order_details') final  List<OrderDetailModel>? orderDetails, @JsonKey(name: 'created_at') this.createdAt}): _orderDetails = orderDetails;
  factory _OrderModel.fromJson(Map<String, dynamic> json) => _$OrderModelFromJson(json);

@override final  int? id;
@override final  String? code;
@override final  StaffModel? staff;
@override final  CustomerModel? customer;
@override@JsonKey(name: 'commission_amount') final  int? commissionAmount;
@override@JsonKey(name: 'sub_total') final  int? subTotal;
@override final  int? total;
@override final  String? note;
@override@JsonKey(name: 'cancellation_reason') final  String? cancellationReason;
@override final  String? status;
@override@JsonKey(name: 'order_type') final  String? orderType;
@override@JsonKey(name: 'payment_method') final  String? paymentMethod;
@override@JsonKey(name: 'discount_amount') final  int? discountAmount;
 final  List<OrderDetailModel>? _orderDetails;
@override@JsonKey(name: 'order_details') List<OrderDetailModel>? get orderDetails {
  final value = _orderDetails;
  if (value == null) return null;
  if (_orderDetails is EqualUnmodifiableListView) return _orderDetails;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'created_at') final  String? createdAt;

/// Create a copy of OrderModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderModelCopyWith<_OrderModel> get copyWith => __$OrderModelCopyWithImpl<_OrderModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderModel&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.staff, staff) || other.staff == staff)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.commissionAmount, commissionAmount) || other.commissionAmount == commissionAmount)&&(identical(other.subTotal, subTotal) || other.subTotal == subTotal)&&(identical(other.total, total) || other.total == total)&&(identical(other.note, note) || other.note == note)&&(identical(other.cancellationReason, cancellationReason) || other.cancellationReason == cancellationReason)&&(identical(other.status, status) || other.status == status)&&(identical(other.orderType, orderType) || other.orderType == orderType)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.discountAmount, discountAmount) || other.discountAmount == discountAmount)&&const DeepCollectionEquality().equals(other._orderDetails, _orderDetails)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,code,staff,customer,commissionAmount,subTotal,total,note,cancellationReason,status,orderType,paymentMethod,discountAmount,const DeepCollectionEquality().hash(_orderDetails),createdAt);

@override
String toString() {
  return 'OrderModel(id: $id, code: $code, staff: $staff, customer: $customer, commissionAmount: $commissionAmount, subTotal: $subTotal, total: $total, note: $note, cancellationReason: $cancellationReason, status: $status, orderType: $orderType, paymentMethod: $paymentMethod, discountAmount: $discountAmount, orderDetails: $orderDetails, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$OrderModelCopyWith<$Res> implements $OrderModelCopyWith<$Res> {
  factory _$OrderModelCopyWith(_OrderModel value, $Res Function(_OrderModel) _then) = __$OrderModelCopyWithImpl;
@override @useResult
$Res call({
 int? id, String? code, StaffModel? staff, CustomerModel? customer,@JsonKey(name: 'commission_amount') int? commissionAmount,@JsonKey(name: 'sub_total') int? subTotal, int? total, String? note,@JsonKey(name: 'cancellation_reason') String? cancellationReason, String? status,@JsonKey(name: 'order_type') String? orderType,@JsonKey(name: 'payment_method') String? paymentMethod,@JsonKey(name: 'discount_amount') int? discountAmount,@JsonKey(name: 'order_details') List<OrderDetailModel>? orderDetails,@JsonKey(name: 'created_at') String? createdAt
});


@override $StaffModelCopyWith<$Res>? get staff;@override $CustomerModelCopyWith<$Res>? get customer;

}
/// @nodoc
class __$OrderModelCopyWithImpl<$Res>
    implements _$OrderModelCopyWith<$Res> {
  __$OrderModelCopyWithImpl(this._self, this._then);

  final _OrderModel _self;
  final $Res Function(_OrderModel) _then;

/// Create a copy of OrderModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? code = freezed,Object? staff = freezed,Object? customer = freezed,Object? commissionAmount = freezed,Object? subTotal = freezed,Object? total = freezed,Object? note = freezed,Object? cancellationReason = freezed,Object? status = freezed,Object? orderType = freezed,Object? paymentMethod = freezed,Object? discountAmount = freezed,Object? orderDetails = freezed,Object? createdAt = freezed,}) {
  return _then(_OrderModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,staff: freezed == staff ? _self.staff : staff // ignore: cast_nullable_to_non_nullable
as StaffModel?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as CustomerModel?,commissionAmount: freezed == commissionAmount ? _self.commissionAmount : commissionAmount // ignore: cast_nullable_to_non_nullable
as int?,subTotal: freezed == subTotal ? _self.subTotal : subTotal // ignore: cast_nullable_to_non_nullable
as int?,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,cancellationReason: freezed == cancellationReason ? _self.cancellationReason : cancellationReason // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,orderType: freezed == orderType ? _self.orderType : orderType // ignore: cast_nullable_to_non_nullable
as String?,paymentMethod: freezed == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as String?,discountAmount: freezed == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as int?,orderDetails: freezed == orderDetails ? _self._orderDetails : orderDetails // ignore: cast_nullable_to_non_nullable
as List<OrderDetailModel>?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of OrderModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StaffModelCopyWith<$Res>? get staff {
    if (_self.staff == null) {
    return null;
  }

  return $StaffModelCopyWith<$Res>(_self.staff!, (value) {
    return _then(_self.copyWith(staff: value));
  });
}/// Create a copy of OrderModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CustomerModelCopyWith<$Res>? get customer {
    if (_self.customer == null) {
    return null;
  }

  return $CustomerModelCopyWith<$Res>(_self.customer!, (value) {
    return _then(_self.copyWith(customer: value));
  });
}
}

// dart format on
