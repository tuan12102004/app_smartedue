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

 int? get id; String? get code; IdNameModel? get staff; CustomerInfoModel? get customer; double? get commissionAmount; double? get subTotal; double? get total; String? get note; String? get cancellationReason; String? get status; String? get orderType; String? get paymentMethod; double? get shippingFee; double? get discountAmount; List<OrderDetailModel>? get orderDetails; String? get createdAt;
/// Create a copy of OrderModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderModelCopyWith<OrderModel> get copyWith => _$OrderModelCopyWithImpl<OrderModel>(this as OrderModel, _$identity);

  /// Serializes this OrderModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderModel&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.staff, staff) || other.staff == staff)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.commissionAmount, commissionAmount) || other.commissionAmount == commissionAmount)&&(identical(other.subTotal, subTotal) || other.subTotal == subTotal)&&(identical(other.total, total) || other.total == total)&&(identical(other.note, note) || other.note == note)&&(identical(other.cancellationReason, cancellationReason) || other.cancellationReason == cancellationReason)&&(identical(other.status, status) || other.status == status)&&(identical(other.orderType, orderType) || other.orderType == orderType)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.shippingFee, shippingFee) || other.shippingFee == shippingFee)&&(identical(other.discountAmount, discountAmount) || other.discountAmount == discountAmount)&&const DeepCollectionEquality().equals(other.orderDetails, orderDetails)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,code,staff,customer,commissionAmount,subTotal,total,note,cancellationReason,status,orderType,paymentMethod,shippingFee,discountAmount,const DeepCollectionEquality().hash(orderDetails),createdAt);

@override
String toString() {
  return 'OrderModel(id: $id, code: $code, staff: $staff, customer: $customer, commissionAmount: $commissionAmount, subTotal: $subTotal, total: $total, note: $note, cancellationReason: $cancellationReason, status: $status, orderType: $orderType, paymentMethod: $paymentMethod, shippingFee: $shippingFee, discountAmount: $discountAmount, orderDetails: $orderDetails, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $OrderModelCopyWith<$Res>  {
  factory $OrderModelCopyWith(OrderModel value, $Res Function(OrderModel) _then) = _$OrderModelCopyWithImpl;
@useResult
$Res call({
 int? id, String? code, IdNameModel? staff, CustomerInfoModel? customer, double? commissionAmount, double? subTotal, double? total, String? note, String? cancellationReason, String? status, String? orderType, String? paymentMethod, double? shippingFee, double? discountAmount, List<OrderDetailModel>? orderDetails, String? createdAt
});


$IdNameModelCopyWith<$Res>? get staff;$CustomerInfoModelCopyWith<$Res>? get customer;

}
/// @nodoc
class _$OrderModelCopyWithImpl<$Res>
    implements $OrderModelCopyWith<$Res> {
  _$OrderModelCopyWithImpl(this._self, this._then);

  final OrderModel _self;
  final $Res Function(OrderModel) _then;

/// Create a copy of OrderModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? code = freezed,Object? staff = freezed,Object? customer = freezed,Object? commissionAmount = freezed,Object? subTotal = freezed,Object? total = freezed,Object? note = freezed,Object? cancellationReason = freezed,Object? status = freezed,Object? orderType = freezed,Object? paymentMethod = freezed,Object? shippingFee = freezed,Object? discountAmount = freezed,Object? orderDetails = freezed,Object? createdAt = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,staff: freezed == staff ? _self.staff : staff // ignore: cast_nullable_to_non_nullable
as IdNameModel?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as CustomerInfoModel?,commissionAmount: freezed == commissionAmount ? _self.commissionAmount : commissionAmount // ignore: cast_nullable_to_non_nullable
as double?,subTotal: freezed == subTotal ? _self.subTotal : subTotal // ignore: cast_nullable_to_non_nullable
as double?,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,cancellationReason: freezed == cancellationReason ? _self.cancellationReason : cancellationReason // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,orderType: freezed == orderType ? _self.orderType : orderType // ignore: cast_nullable_to_non_nullable
as String?,paymentMethod: freezed == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as String?,shippingFee: freezed == shippingFee ? _self.shippingFee : shippingFee // ignore: cast_nullable_to_non_nullable
as double?,discountAmount: freezed == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as double?,orderDetails: freezed == orderDetails ? _self.orderDetails : orderDetails // ignore: cast_nullable_to_non_nullable
as List<OrderDetailModel>?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of OrderModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IdNameModelCopyWith<$Res>? get staff {
    if (_self.staff == null) {
    return null;
  }

  return $IdNameModelCopyWith<$Res>(_self.staff!, (value) {
    return _then(_self.copyWith(staff: value));
  });
}/// Create a copy of OrderModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CustomerInfoModelCopyWith<$Res>? get customer {
    if (_self.customer == null) {
    return null;
  }

  return $CustomerInfoModelCopyWith<$Res>(_self.customer!, (value) {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  String? code,  IdNameModel? staff,  CustomerInfoModel? customer,  double? commissionAmount,  double? subTotal,  double? total,  String? note,  String? cancellationReason,  String? status,  String? orderType,  String? paymentMethod,  double? shippingFee,  double? discountAmount,  List<OrderDetailModel>? orderDetails,  String? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderModel() when $default != null:
return $default(_that.id,_that.code,_that.staff,_that.customer,_that.commissionAmount,_that.subTotal,_that.total,_that.note,_that.cancellationReason,_that.status,_that.orderType,_that.paymentMethod,_that.shippingFee,_that.discountAmount,_that.orderDetails,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  String? code,  IdNameModel? staff,  CustomerInfoModel? customer,  double? commissionAmount,  double? subTotal,  double? total,  String? note,  String? cancellationReason,  String? status,  String? orderType,  String? paymentMethod,  double? shippingFee,  double? discountAmount,  List<OrderDetailModel>? orderDetails,  String? createdAt)  $default,) {final _that = this;
switch (_that) {
case _OrderModel():
return $default(_that.id,_that.code,_that.staff,_that.customer,_that.commissionAmount,_that.subTotal,_that.total,_that.note,_that.cancellationReason,_that.status,_that.orderType,_that.paymentMethod,_that.shippingFee,_that.discountAmount,_that.orderDetails,_that.createdAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  String? code,  IdNameModel? staff,  CustomerInfoModel? customer,  double? commissionAmount,  double? subTotal,  double? total,  String? note,  String? cancellationReason,  String? status,  String? orderType,  String? paymentMethod,  double? shippingFee,  double? discountAmount,  List<OrderDetailModel>? orderDetails,  String? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _OrderModel() when $default != null:
return $default(_that.id,_that.code,_that.staff,_that.customer,_that.commissionAmount,_that.subTotal,_that.total,_that.note,_that.cancellationReason,_that.status,_that.orderType,_that.paymentMethod,_that.shippingFee,_that.discountAmount,_that.orderDetails,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderModel implements OrderModel {
   _OrderModel({required this.id, required this.code, required this.staff, required this.customer, required this.commissionAmount, required this.subTotal, required this.total, required this.note, required this.cancellationReason, required this.status, required this.orderType, required this.paymentMethod, required this.shippingFee, required this.discountAmount, required final  List<OrderDetailModel>? orderDetails, required this.createdAt}): _orderDetails = orderDetails;
  factory _OrderModel.fromJson(Map<String, dynamic> json) => _$OrderModelFromJson(json);

@override final  int? id;
@override final  String? code;
@override final  IdNameModel? staff;
@override final  CustomerInfoModel? customer;
@override final  double? commissionAmount;
@override final  double? subTotal;
@override final  double? total;
@override final  String? note;
@override final  String? cancellationReason;
@override final  String? status;
@override final  String? orderType;
@override final  String? paymentMethod;
@override final  double? shippingFee;
@override final  double? discountAmount;
 final  List<OrderDetailModel>? _orderDetails;
@override List<OrderDetailModel>? get orderDetails {
  final value = _orderDetails;
  if (value == null) return null;
  if (_orderDetails is EqualUnmodifiableListView) return _orderDetails;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? createdAt;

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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderModel&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.staff, staff) || other.staff == staff)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.commissionAmount, commissionAmount) || other.commissionAmount == commissionAmount)&&(identical(other.subTotal, subTotal) || other.subTotal == subTotal)&&(identical(other.total, total) || other.total == total)&&(identical(other.note, note) || other.note == note)&&(identical(other.cancellationReason, cancellationReason) || other.cancellationReason == cancellationReason)&&(identical(other.status, status) || other.status == status)&&(identical(other.orderType, orderType) || other.orderType == orderType)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.shippingFee, shippingFee) || other.shippingFee == shippingFee)&&(identical(other.discountAmount, discountAmount) || other.discountAmount == discountAmount)&&const DeepCollectionEquality().equals(other._orderDetails, _orderDetails)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,code,staff,customer,commissionAmount,subTotal,total,note,cancellationReason,status,orderType,paymentMethod,shippingFee,discountAmount,const DeepCollectionEquality().hash(_orderDetails),createdAt);

@override
String toString() {
  return 'OrderModel(id: $id, code: $code, staff: $staff, customer: $customer, commissionAmount: $commissionAmount, subTotal: $subTotal, total: $total, note: $note, cancellationReason: $cancellationReason, status: $status, orderType: $orderType, paymentMethod: $paymentMethod, shippingFee: $shippingFee, discountAmount: $discountAmount, orderDetails: $orderDetails, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$OrderModelCopyWith<$Res> implements $OrderModelCopyWith<$Res> {
  factory _$OrderModelCopyWith(_OrderModel value, $Res Function(_OrderModel) _then) = __$OrderModelCopyWithImpl;
@override @useResult
$Res call({
 int? id, String? code, IdNameModel? staff, CustomerInfoModel? customer, double? commissionAmount, double? subTotal, double? total, String? note, String? cancellationReason, String? status, String? orderType, String? paymentMethod, double? shippingFee, double? discountAmount, List<OrderDetailModel>? orderDetails, String? createdAt
});


@override $IdNameModelCopyWith<$Res>? get staff;@override $CustomerInfoModelCopyWith<$Res>? get customer;

}
/// @nodoc
class __$OrderModelCopyWithImpl<$Res>
    implements _$OrderModelCopyWith<$Res> {
  __$OrderModelCopyWithImpl(this._self, this._then);

  final _OrderModel _self;
  final $Res Function(_OrderModel) _then;

/// Create a copy of OrderModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? code = freezed,Object? staff = freezed,Object? customer = freezed,Object? commissionAmount = freezed,Object? subTotal = freezed,Object? total = freezed,Object? note = freezed,Object? cancellationReason = freezed,Object? status = freezed,Object? orderType = freezed,Object? paymentMethod = freezed,Object? shippingFee = freezed,Object? discountAmount = freezed,Object? orderDetails = freezed,Object? createdAt = freezed,}) {
  return _then(_OrderModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,staff: freezed == staff ? _self.staff : staff // ignore: cast_nullable_to_non_nullable
as IdNameModel?,customer: freezed == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as CustomerInfoModel?,commissionAmount: freezed == commissionAmount ? _self.commissionAmount : commissionAmount // ignore: cast_nullable_to_non_nullable
as double?,subTotal: freezed == subTotal ? _self.subTotal : subTotal // ignore: cast_nullable_to_non_nullable
as double?,total: freezed == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,cancellationReason: freezed == cancellationReason ? _self.cancellationReason : cancellationReason // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,orderType: freezed == orderType ? _self.orderType : orderType // ignore: cast_nullable_to_non_nullable
as String?,paymentMethod: freezed == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as String?,shippingFee: freezed == shippingFee ? _self.shippingFee : shippingFee // ignore: cast_nullable_to_non_nullable
as double?,discountAmount: freezed == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as double?,orderDetails: freezed == orderDetails ? _self._orderDetails : orderDetails // ignore: cast_nullable_to_non_nullable
as List<OrderDetailModel>?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of OrderModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IdNameModelCopyWith<$Res>? get staff {
    if (_self.staff == null) {
    return null;
  }

  return $IdNameModelCopyWith<$Res>(_self.staff!, (value) {
    return _then(_self.copyWith(staff: value));
  });
}/// Create a copy of OrderModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CustomerInfoModelCopyWith<$Res>? get customer {
    if (_self.customer == null) {
    return null;
  }

  return $CustomerInfoModelCopyWith<$Res>(_self.customer!, (value) {
    return _then(_self.copyWith(customer: value));
  });
}
}

// dart format on
