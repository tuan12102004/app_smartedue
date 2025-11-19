// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OrderState {

 bool get isLoading; bool get isAddNewOrderSuccess; OrderEntity? get detailOrder; Failure? get failure;
/// Create a copy of OrderState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderStateCopyWith<OrderState> get copyWith => _$OrderStateCopyWithImpl<OrderState>(this as OrderState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isAddNewOrderSuccess, isAddNewOrderSuccess) || other.isAddNewOrderSuccess == isAddNewOrderSuccess)&&(identical(other.detailOrder, detailOrder) || other.detailOrder == detailOrder)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,isAddNewOrderSuccess,detailOrder,failure);

@override
String toString() {
  return 'OrderState(isLoading: $isLoading, isAddNewOrderSuccess: $isAddNewOrderSuccess, detailOrder: $detailOrder, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $OrderStateCopyWith<$Res>  {
  factory $OrderStateCopyWith(OrderState value, $Res Function(OrderState) _then) = _$OrderStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, bool isAddNewOrderSuccess, OrderEntity? detailOrder, Failure? failure
});




}
/// @nodoc
class _$OrderStateCopyWithImpl<$Res>
    implements $OrderStateCopyWith<$Res> {
  _$OrderStateCopyWithImpl(this._self, this._then);

  final OrderState _self;
  final $Res Function(OrderState) _then;

/// Create a copy of OrderState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? isAddNewOrderSuccess = null,Object? detailOrder = freezed,Object? failure = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isAddNewOrderSuccess: null == isAddNewOrderSuccess ? _self.isAddNewOrderSuccess : isAddNewOrderSuccess // ignore: cast_nullable_to_non_nullable
as bool,detailOrder: freezed == detailOrder ? _self.detailOrder : detailOrder // ignore: cast_nullable_to_non_nullable
as OrderEntity?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderState].
extension OrderStatePatterns on OrderState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderState value)  $default,){
final _that = this;
switch (_that) {
case _OrderState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderState value)?  $default,){
final _that = this;
switch (_that) {
case _OrderState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  bool isAddNewOrderSuccess,  OrderEntity? detailOrder,  Failure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderState() when $default != null:
return $default(_that.isLoading,_that.isAddNewOrderSuccess,_that.detailOrder,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  bool isAddNewOrderSuccess,  OrderEntity? detailOrder,  Failure? failure)  $default,) {final _that = this;
switch (_that) {
case _OrderState():
return $default(_that.isLoading,_that.isAddNewOrderSuccess,_that.detailOrder,_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  bool isAddNewOrderSuccess,  OrderEntity? detailOrder,  Failure? failure)?  $default,) {final _that = this;
switch (_that) {
case _OrderState() when $default != null:
return $default(_that.isLoading,_that.isAddNewOrderSuccess,_that.detailOrder,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _OrderState implements OrderState {
  const _OrderState({this.isLoading = false, this.isAddNewOrderSuccess = false, this.detailOrder, this.failure});
  

@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isAddNewOrderSuccess;
@override final  OrderEntity? detailOrder;
@override final  Failure? failure;

/// Create a copy of OrderState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderStateCopyWith<_OrderState> get copyWith => __$OrderStateCopyWithImpl<_OrderState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isAddNewOrderSuccess, isAddNewOrderSuccess) || other.isAddNewOrderSuccess == isAddNewOrderSuccess)&&(identical(other.detailOrder, detailOrder) || other.detailOrder == detailOrder)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,isAddNewOrderSuccess,detailOrder,failure);

@override
String toString() {
  return 'OrderState(isLoading: $isLoading, isAddNewOrderSuccess: $isAddNewOrderSuccess, detailOrder: $detailOrder, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$OrderStateCopyWith<$Res> implements $OrderStateCopyWith<$Res> {
  factory _$OrderStateCopyWith(_OrderState value, $Res Function(_OrderState) _then) = __$OrderStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, bool isAddNewOrderSuccess, OrderEntity? detailOrder, Failure? failure
});




}
/// @nodoc
class __$OrderStateCopyWithImpl<$Res>
    implements _$OrderStateCopyWith<$Res> {
  __$OrderStateCopyWithImpl(this._self, this._then);

  final _OrderState _self;
  final $Res Function(_OrderState) _then;

/// Create a copy of OrderState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? isAddNewOrderSuccess = null,Object? detailOrder = freezed,Object? failure = freezed,}) {
  return _then(_OrderState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isAddNewOrderSuccess: null == isAddNewOrderSuccess ? _self.isAddNewOrderSuccess : isAddNewOrderSuccess // ignore: cast_nullable_to_non_nullable
as bool,detailOrder: freezed == detailOrder ? _self.detailOrder : detailOrder // ignore: cast_nullable_to_non_nullable
as OrderEntity?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}


}

/// @nodoc
mixin _$OrderEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OrderEvent()';
}


}

/// @nodoc
class $OrderEventCopyWith<$Res>  {
$OrderEventCopyWith(OrderEvent _, $Res Function(OrderEvent) __);
}


/// Adds pattern-matching-related methods to [OrderEvent].
extension OrderEventPatterns on OrderEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( GetOrderDetail value)?  getOrderDetail,TResult Function( AddNewOrder value)?  addNewOrder,required TResult orElse(),}){
final _that = this;
switch (_that) {
case GetOrderDetail() when getOrderDetail != null:
return getOrderDetail(_that);case AddNewOrder() when addNewOrder != null:
return addNewOrder(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( GetOrderDetail value)  getOrderDetail,required TResult Function( AddNewOrder value)  addNewOrder,}){
final _that = this;
switch (_that) {
case GetOrderDetail():
return getOrderDetail(_that);case AddNewOrder():
return addNewOrder(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( GetOrderDetail value)?  getOrderDetail,TResult? Function( AddNewOrder value)?  addNewOrder,}){
final _that = this;
switch (_that) {
case GetOrderDetail() when getOrderDetail != null:
return getOrderDetail(_that);case AddNewOrder() when addNewOrder != null:
return addNewOrder(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int id)?  getOrderDetail,TResult Function( int idCustomer,  List<CartItem> cartItems)?  addNewOrder,required TResult orElse(),}) {final _that = this;
switch (_that) {
case GetOrderDetail() when getOrderDetail != null:
return getOrderDetail(_that.id);case AddNewOrder() when addNewOrder != null:
return addNewOrder(_that.idCustomer,_that.cartItems);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int id)  getOrderDetail,required TResult Function( int idCustomer,  List<CartItem> cartItems)  addNewOrder,}) {final _that = this;
switch (_that) {
case GetOrderDetail():
return getOrderDetail(_that.id);case AddNewOrder():
return addNewOrder(_that.idCustomer,_that.cartItems);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int id)?  getOrderDetail,TResult? Function( int idCustomer,  List<CartItem> cartItems)?  addNewOrder,}) {final _that = this;
switch (_that) {
case GetOrderDetail() when getOrderDetail != null:
return getOrderDetail(_that.id);case AddNewOrder() when addNewOrder != null:
return addNewOrder(_that.idCustomer,_that.cartItems);case _:
  return null;

}
}

}

/// @nodoc


class GetOrderDetail implements OrderEvent {
  const GetOrderDetail({required this.id});
  

 final  int id;

/// Create a copy of OrderEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetOrderDetailCopyWith<GetOrderDetail> get copyWith => _$GetOrderDetailCopyWithImpl<GetOrderDetail>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetOrderDetail&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'OrderEvent.getOrderDetail(id: $id)';
}


}

/// @nodoc
abstract mixin class $GetOrderDetailCopyWith<$Res> implements $OrderEventCopyWith<$Res> {
  factory $GetOrderDetailCopyWith(GetOrderDetail value, $Res Function(GetOrderDetail) _then) = _$GetOrderDetailCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$GetOrderDetailCopyWithImpl<$Res>
    implements $GetOrderDetailCopyWith<$Res> {
  _$GetOrderDetailCopyWithImpl(this._self, this._then);

  final GetOrderDetail _self;
  final $Res Function(GetOrderDetail) _then;

/// Create a copy of OrderEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(GetOrderDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class AddNewOrder implements OrderEvent {
  const AddNewOrder({required this.idCustomer, required final  List<CartItem> cartItems}): _cartItems = cartItems;
  

 final  int idCustomer;
 final  List<CartItem> _cartItems;
 List<CartItem> get cartItems {
  if (_cartItems is EqualUnmodifiableListView) return _cartItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cartItems);
}


/// Create a copy of OrderEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddNewOrderCopyWith<AddNewOrder> get copyWith => _$AddNewOrderCopyWithImpl<AddNewOrder>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddNewOrder&&(identical(other.idCustomer, idCustomer) || other.idCustomer == idCustomer)&&const DeepCollectionEquality().equals(other._cartItems, _cartItems));
}


@override
int get hashCode => Object.hash(runtimeType,idCustomer,const DeepCollectionEquality().hash(_cartItems));

@override
String toString() {
  return 'OrderEvent.addNewOrder(idCustomer: $idCustomer, cartItems: $cartItems)';
}


}

/// @nodoc
abstract mixin class $AddNewOrderCopyWith<$Res> implements $OrderEventCopyWith<$Res> {
  factory $AddNewOrderCopyWith(AddNewOrder value, $Res Function(AddNewOrder) _then) = _$AddNewOrderCopyWithImpl;
@useResult
$Res call({
 int idCustomer, List<CartItem> cartItems
});




}
/// @nodoc
class _$AddNewOrderCopyWithImpl<$Res>
    implements $AddNewOrderCopyWith<$Res> {
  _$AddNewOrderCopyWithImpl(this._self, this._then);

  final AddNewOrder _self;
  final $Res Function(AddNewOrder) _then;

/// Create a copy of OrderEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? idCustomer = null,Object? cartItems = null,}) {
  return _then(AddNewOrder(
idCustomer: null == idCustomer ? _self.idCustomer : idCustomer // ignore: cast_nullable_to_non_nullable
as int,cartItems: null == cartItems ? _self._cartItems : cartItems // ignore: cast_nullable_to_non_nullable
as List<CartItem>,
  ));
}


}

// dart format on
