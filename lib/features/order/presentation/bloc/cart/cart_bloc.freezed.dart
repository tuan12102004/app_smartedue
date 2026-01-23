// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cart_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CartState {

 List<CartItem> get items;
/// Create a copy of CartState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CartStateCopyWith<CartState> get copyWith => _$CartStateCopyWithImpl<CartState>(this as CartState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CartState&&const DeepCollectionEquality().equals(other.items, items));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items));

@override
String toString() {
  return 'CartState(items: $items)';
}


}

/// @nodoc
abstract mixin class $CartStateCopyWith<$Res>  {
  factory $CartStateCopyWith(CartState value, $Res Function(CartState) _then) = _$CartStateCopyWithImpl;
@useResult
$Res call({
 List<CartItem> items
});




}
/// @nodoc
class _$CartStateCopyWithImpl<$Res>
    implements $CartStateCopyWith<$Res> {
  _$CartStateCopyWithImpl(this._self, this._then);

  final CartState _self;
  final $Res Function(CartState) _then;

/// Create a copy of CartState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,}) {
  return _then(_self.copyWith(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<CartItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [CartState].
extension CartStatePatterns on CartState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CartState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CartState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CartState value)  $default,){
final _that = this;
switch (_that) {
case _CartState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CartState value)?  $default,){
final _that = this;
switch (_that) {
case _CartState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CartItem> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CartState() when $default != null:
return $default(_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CartItem> items)  $default,) {final _that = this;
switch (_that) {
case _CartState():
return $default(_that.items);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CartItem> items)?  $default,) {final _that = this;
switch (_that) {
case _CartState() when $default != null:
return $default(_that.items);case _:
  return null;

}
}

}

/// @nodoc


class _CartState implements CartState {
  const _CartState({final  List<CartItem> items = const []}): _items = items;
  

 final  List<CartItem> _items;
@override@JsonKey() List<CartItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of CartState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CartStateCopyWith<_CartState> get copyWith => __$CartStateCopyWithImpl<_CartState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CartState&&const DeepCollectionEquality().equals(other._items, _items));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'CartState(items: $items)';
}


}

/// @nodoc
abstract mixin class _$CartStateCopyWith<$Res> implements $CartStateCopyWith<$Res> {
  factory _$CartStateCopyWith(_CartState value, $Res Function(_CartState) _then) = __$CartStateCopyWithImpl;
@override @useResult
$Res call({
 List<CartItem> items
});




}
/// @nodoc
class __$CartStateCopyWithImpl<$Res>
    implements _$CartStateCopyWith<$Res> {
  __$CartStateCopyWithImpl(this._self, this._then);

  final _CartState _self;
  final $Res Function(_CartState) _then;

/// Create a copy of CartState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,}) {
  return _then(_CartState(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<CartItem>,
  ));
}


}

/// @nodoc
mixin _$CartEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CartEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CartEvent()';
}


}

/// @nodoc
class $CartEventCopyWith<$Res>  {
$CartEventCopyWith(CartEvent _, $Res Function(CartEvent) __);
}


/// Adds pattern-matching-related methods to [CartEvent].
extension CartEventPatterns on CartEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AddToCart value)?  addToCart,TResult Function( RemoveFromCart value)?  removeFromCart,TResult Function( ClearCart value)?  clearCart,TResult Function( UpdateCartItem value)?  updateCartItem,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AddToCart() when addToCart != null:
return addToCart(_that);case RemoveFromCart() when removeFromCart != null:
return removeFromCart(_that);case ClearCart() when clearCart != null:
return clearCart(_that);case UpdateCartItem() when updateCartItem != null:
return updateCartItem(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AddToCart value)  addToCart,required TResult Function( RemoveFromCart value)  removeFromCart,required TResult Function( ClearCart value)  clearCart,required TResult Function( UpdateCartItem value)  updateCartItem,}){
final _that = this;
switch (_that) {
case AddToCart():
return addToCart(_that);case RemoveFromCart():
return removeFromCart(_that);case ClearCart():
return clearCart(_that);case UpdateCartItem():
return updateCartItem(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AddToCart value)?  addToCart,TResult? Function( RemoveFromCart value)?  removeFromCart,TResult? Function( ClearCart value)?  clearCart,TResult? Function( UpdateCartItem value)?  updateCartItem,}){
final _that = this;
switch (_that) {
case AddToCart() when addToCart != null:
return addToCart(_that);case RemoveFromCart() when removeFromCart != null:
return removeFromCart(_that);case ClearCart() when clearCart != null:
return clearCart(_that);case UpdateCartItem() when updateCartItem != null:
return updateCartItem(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( ProductEntity product,  VariationEntity selectedVariation,  String typeAttributeName,  String choiceAttributeName)?  addToCart,TResult Function( int index)?  removeFromCart,TResult Function()?  clearCart,TResult Function( int index,  ProductEntity product,  VariationEntity selectedVariation,  String typeAttributeName,  String choiceAttributeName)?  updateCartItem,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AddToCart() when addToCart != null:
return addToCart(_that.product,_that.selectedVariation,_that.typeAttributeName,_that.choiceAttributeName);case RemoveFromCart() when removeFromCart != null:
return removeFromCart(_that.index);case ClearCart() when clearCart != null:
return clearCart();case UpdateCartItem() when updateCartItem != null:
return updateCartItem(_that.index,_that.product,_that.selectedVariation,_that.typeAttributeName,_that.choiceAttributeName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( ProductEntity product,  VariationEntity selectedVariation,  String typeAttributeName,  String choiceAttributeName)  addToCart,required TResult Function( int index)  removeFromCart,required TResult Function()  clearCart,required TResult Function( int index,  ProductEntity product,  VariationEntity selectedVariation,  String typeAttributeName,  String choiceAttributeName)  updateCartItem,}) {final _that = this;
switch (_that) {
case AddToCart():
return addToCart(_that.product,_that.selectedVariation,_that.typeAttributeName,_that.choiceAttributeName);case RemoveFromCart():
return removeFromCart(_that.index);case ClearCart():
return clearCart();case UpdateCartItem():
return updateCartItem(_that.index,_that.product,_that.selectedVariation,_that.typeAttributeName,_that.choiceAttributeName);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( ProductEntity product,  VariationEntity selectedVariation,  String typeAttributeName,  String choiceAttributeName)?  addToCart,TResult? Function( int index)?  removeFromCart,TResult? Function()?  clearCart,TResult? Function( int index,  ProductEntity product,  VariationEntity selectedVariation,  String typeAttributeName,  String choiceAttributeName)?  updateCartItem,}) {final _that = this;
switch (_that) {
case AddToCart() when addToCart != null:
return addToCart(_that.product,_that.selectedVariation,_that.typeAttributeName,_that.choiceAttributeName);case RemoveFromCart() when removeFromCart != null:
return removeFromCart(_that.index);case ClearCart() when clearCart != null:
return clearCart();case UpdateCartItem() when updateCartItem != null:
return updateCartItem(_that.index,_that.product,_that.selectedVariation,_that.typeAttributeName,_that.choiceAttributeName);case _:
  return null;

}
}

}

/// @nodoc


class AddToCart implements CartEvent {
  const AddToCart({required this.product, required this.selectedVariation, required this.typeAttributeName, required this.choiceAttributeName});
  

 final  ProductEntity product;
 final  VariationEntity selectedVariation;
 final  String typeAttributeName;
 final  String choiceAttributeName;

/// Create a copy of CartEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddToCartCopyWith<AddToCart> get copyWith => _$AddToCartCopyWithImpl<AddToCart>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddToCart&&(identical(other.product, product) || other.product == product)&&(identical(other.selectedVariation, selectedVariation) || other.selectedVariation == selectedVariation)&&(identical(other.typeAttributeName, typeAttributeName) || other.typeAttributeName == typeAttributeName)&&(identical(other.choiceAttributeName, choiceAttributeName) || other.choiceAttributeName == choiceAttributeName));
}


@override
int get hashCode => Object.hash(runtimeType,product,selectedVariation,typeAttributeName,choiceAttributeName);

@override
String toString() {
  return 'CartEvent.addToCart(product: $product, selectedVariation: $selectedVariation, typeAttributeName: $typeAttributeName, choiceAttributeName: $choiceAttributeName)';
}


}

/// @nodoc
abstract mixin class $AddToCartCopyWith<$Res> implements $CartEventCopyWith<$Res> {
  factory $AddToCartCopyWith(AddToCart value, $Res Function(AddToCart) _then) = _$AddToCartCopyWithImpl;
@useResult
$Res call({
 ProductEntity product, VariationEntity selectedVariation, String typeAttributeName, String choiceAttributeName
});




}
/// @nodoc
class _$AddToCartCopyWithImpl<$Res>
    implements $AddToCartCopyWith<$Res> {
  _$AddToCartCopyWithImpl(this._self, this._then);

  final AddToCart _self;
  final $Res Function(AddToCart) _then;

/// Create a copy of CartEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? product = null,Object? selectedVariation = null,Object? typeAttributeName = null,Object? choiceAttributeName = null,}) {
  return _then(AddToCart(
product: null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as ProductEntity,selectedVariation: null == selectedVariation ? _self.selectedVariation : selectedVariation // ignore: cast_nullable_to_non_nullable
as VariationEntity,typeAttributeName: null == typeAttributeName ? _self.typeAttributeName : typeAttributeName // ignore: cast_nullable_to_non_nullable
as String,choiceAttributeName: null == choiceAttributeName ? _self.choiceAttributeName : choiceAttributeName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class RemoveFromCart implements CartEvent {
  const RemoveFromCart({required this.index});
  

 final  int index;

/// Create a copy of CartEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RemoveFromCartCopyWith<RemoveFromCart> get copyWith => _$RemoveFromCartCopyWithImpl<RemoveFromCart>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RemoveFromCart&&(identical(other.index, index) || other.index == index));
}


@override
int get hashCode => Object.hash(runtimeType,index);

@override
String toString() {
  return 'CartEvent.removeFromCart(index: $index)';
}


}

/// @nodoc
abstract mixin class $RemoveFromCartCopyWith<$Res> implements $CartEventCopyWith<$Res> {
  factory $RemoveFromCartCopyWith(RemoveFromCart value, $Res Function(RemoveFromCart) _then) = _$RemoveFromCartCopyWithImpl;
@useResult
$Res call({
 int index
});




}
/// @nodoc
class _$RemoveFromCartCopyWithImpl<$Res>
    implements $RemoveFromCartCopyWith<$Res> {
  _$RemoveFromCartCopyWithImpl(this._self, this._then);

  final RemoveFromCart _self;
  final $Res Function(RemoveFromCart) _then;

/// Create a copy of CartEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? index = null,}) {
  return _then(RemoveFromCart(
index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class ClearCart implements CartEvent {
  const ClearCart();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClearCart);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CartEvent.clearCart()';
}


}




/// @nodoc


class UpdateCartItem implements CartEvent {
  const UpdateCartItem({required this.index, required this.product, required this.selectedVariation, required this.typeAttributeName, required this.choiceAttributeName});
  

 final  int index;
 final  ProductEntity product;
 final  VariationEntity selectedVariation;
 final  String typeAttributeName;
 final  String choiceAttributeName;

/// Create a copy of CartEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateCartItemCopyWith<UpdateCartItem> get copyWith => _$UpdateCartItemCopyWithImpl<UpdateCartItem>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateCartItem&&(identical(other.index, index) || other.index == index)&&(identical(other.product, product) || other.product == product)&&(identical(other.selectedVariation, selectedVariation) || other.selectedVariation == selectedVariation)&&(identical(other.typeAttributeName, typeAttributeName) || other.typeAttributeName == typeAttributeName)&&(identical(other.choiceAttributeName, choiceAttributeName) || other.choiceAttributeName == choiceAttributeName));
}


@override
int get hashCode => Object.hash(runtimeType,index,product,selectedVariation,typeAttributeName,choiceAttributeName);

@override
String toString() {
  return 'CartEvent.updateCartItem(index: $index, product: $product, selectedVariation: $selectedVariation, typeAttributeName: $typeAttributeName, choiceAttributeName: $choiceAttributeName)';
}


}

/// @nodoc
abstract mixin class $UpdateCartItemCopyWith<$Res> implements $CartEventCopyWith<$Res> {
  factory $UpdateCartItemCopyWith(UpdateCartItem value, $Res Function(UpdateCartItem) _then) = _$UpdateCartItemCopyWithImpl;
@useResult
$Res call({
 int index, ProductEntity product, VariationEntity selectedVariation, String typeAttributeName, String choiceAttributeName
});




}
/// @nodoc
class _$UpdateCartItemCopyWithImpl<$Res>
    implements $UpdateCartItemCopyWith<$Res> {
  _$UpdateCartItemCopyWithImpl(this._self, this._then);

  final UpdateCartItem _self;
  final $Res Function(UpdateCartItem) _then;

/// Create a copy of CartEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? index = null,Object? product = null,Object? selectedVariation = null,Object? typeAttributeName = null,Object? choiceAttributeName = null,}) {
  return _then(UpdateCartItem(
index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,product: null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as ProductEntity,selectedVariation: null == selectedVariation ? _self.selectedVariation : selectedVariation // ignore: cast_nullable_to_non_nullable
as VariationEntity,typeAttributeName: null == typeAttributeName ? _self.typeAttributeName : typeAttributeName // ignore: cast_nullable_to_non_nullable
as String,choiceAttributeName: null == choiceAttributeName ? _self.choiceAttributeName : choiceAttributeName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
