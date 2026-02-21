// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_detail_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrderDetailModel {

 int? get id;@JsonKey(name: 'product_id') int? get productId; String? get name; int? get price; String? get image; int? get qty; String? get desc;@JsonKey(name: 'commission_type') CommissionTypeModel? get commissionType;@JsonKey(name: 'commission_value') int? get commissionValue;@JsonKey(name: 'commission_amount') int? get commissionAmount;@JsonKey(name: 'attribute_variations') List<AttributeVariationModel>? get attributeVariations;
/// Create a copy of OrderDetailModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderDetailModelCopyWith<OrderDetailModel> get copyWith => _$OrderDetailModelCopyWithImpl<OrderDetailModel>(this as OrderDetailModel, _$identity);

  /// Serializes this OrderDetailModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderDetailModel&&(identical(other.id, id) || other.id == id)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.name, name) || other.name == name)&&(identical(other.price, price) || other.price == price)&&(identical(other.image, image) || other.image == image)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.desc, desc) || other.desc == desc)&&(identical(other.commissionType, commissionType) || other.commissionType == commissionType)&&(identical(other.commissionValue, commissionValue) || other.commissionValue == commissionValue)&&(identical(other.commissionAmount, commissionAmount) || other.commissionAmount == commissionAmount)&&const DeepCollectionEquality().equals(other.attributeVariations, attributeVariations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,productId,name,price,image,qty,desc,commissionType,commissionValue,commissionAmount,const DeepCollectionEquality().hash(attributeVariations));

@override
String toString() {
  return 'OrderDetailModel(id: $id, productId: $productId, name: $name, price: $price, image: $image, qty: $qty, desc: $desc, commissionType: $commissionType, commissionValue: $commissionValue, commissionAmount: $commissionAmount, attributeVariations: $attributeVariations)';
}


}

/// @nodoc
abstract mixin class $OrderDetailModelCopyWith<$Res>  {
  factory $OrderDetailModelCopyWith(OrderDetailModel value, $Res Function(OrderDetailModel) _then) = _$OrderDetailModelCopyWithImpl;
@useResult
$Res call({
 int? id,@JsonKey(name: 'product_id') int? productId, String? name, int? price, String? image, int? qty, String? desc,@JsonKey(name: 'commission_type') CommissionTypeModel? commissionType,@JsonKey(name: 'commission_value') int? commissionValue,@JsonKey(name: 'commission_amount') int? commissionAmount,@JsonKey(name: 'attribute_variations') List<AttributeVariationModel>? attributeVariations
});


$CommissionTypeModelCopyWith<$Res>? get commissionType;

}
/// @nodoc
class _$OrderDetailModelCopyWithImpl<$Res>
    implements $OrderDetailModelCopyWith<$Res> {
  _$OrderDetailModelCopyWithImpl(this._self, this._then);

  final OrderDetailModel _self;
  final $Res Function(OrderDetailModel) _then;

/// Create a copy of OrderDetailModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? productId = freezed,Object? name = freezed,Object? price = freezed,Object? image = freezed,Object? qty = freezed,Object? desc = freezed,Object? commissionType = freezed,Object? commissionValue = freezed,Object? commissionAmount = freezed,Object? attributeVariations = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int?,desc: freezed == desc ? _self.desc : desc // ignore: cast_nullable_to_non_nullable
as String?,commissionType: freezed == commissionType ? _self.commissionType : commissionType // ignore: cast_nullable_to_non_nullable
as CommissionTypeModel?,commissionValue: freezed == commissionValue ? _self.commissionValue : commissionValue // ignore: cast_nullable_to_non_nullable
as int?,commissionAmount: freezed == commissionAmount ? _self.commissionAmount : commissionAmount // ignore: cast_nullable_to_non_nullable
as int?,attributeVariations: freezed == attributeVariations ? _self.attributeVariations : attributeVariations // ignore: cast_nullable_to_non_nullable
as List<AttributeVariationModel>?,
  ));
}
/// Create a copy of OrderDetailModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CommissionTypeModelCopyWith<$Res>? get commissionType {
    if (_self.commissionType == null) {
    return null;
  }

  return $CommissionTypeModelCopyWith<$Res>(_self.commissionType!, (value) {
    return _then(_self.copyWith(commissionType: value));
  });
}
}


/// Adds pattern-matching-related methods to [OrderDetailModel].
extension OrderDetailModelPatterns on OrderDetailModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderDetailModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderDetailModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderDetailModel value)  $default,){
final _that = this;
switch (_that) {
case _OrderDetailModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderDetailModel value)?  $default,){
final _that = this;
switch (_that) {
case _OrderDetailModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id, @JsonKey(name: 'product_id')  int? productId,  String? name,  int? price,  String? image,  int? qty,  String? desc, @JsonKey(name: 'commission_type')  CommissionTypeModel? commissionType, @JsonKey(name: 'commission_value')  int? commissionValue, @JsonKey(name: 'commission_amount')  int? commissionAmount, @JsonKey(name: 'attribute_variations')  List<AttributeVariationModel>? attributeVariations)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderDetailModel() when $default != null:
return $default(_that.id,_that.productId,_that.name,_that.price,_that.image,_that.qty,_that.desc,_that.commissionType,_that.commissionValue,_that.commissionAmount,_that.attributeVariations);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id, @JsonKey(name: 'product_id')  int? productId,  String? name,  int? price,  String? image,  int? qty,  String? desc, @JsonKey(name: 'commission_type')  CommissionTypeModel? commissionType, @JsonKey(name: 'commission_value')  int? commissionValue, @JsonKey(name: 'commission_amount')  int? commissionAmount, @JsonKey(name: 'attribute_variations')  List<AttributeVariationModel>? attributeVariations)  $default,) {final _that = this;
switch (_that) {
case _OrderDetailModel():
return $default(_that.id,_that.productId,_that.name,_that.price,_that.image,_that.qty,_that.desc,_that.commissionType,_that.commissionValue,_that.commissionAmount,_that.attributeVariations);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id, @JsonKey(name: 'product_id')  int? productId,  String? name,  int? price,  String? image,  int? qty,  String? desc, @JsonKey(name: 'commission_type')  CommissionTypeModel? commissionType, @JsonKey(name: 'commission_value')  int? commissionValue, @JsonKey(name: 'commission_amount')  int? commissionAmount, @JsonKey(name: 'attribute_variations')  List<AttributeVariationModel>? attributeVariations)?  $default,) {final _that = this;
switch (_that) {
case _OrderDetailModel() when $default != null:
return $default(_that.id,_that.productId,_that.name,_that.price,_that.image,_that.qty,_that.desc,_that.commissionType,_that.commissionValue,_that.commissionAmount,_that.attributeVariations);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderDetailModel implements OrderDetailModel {
  const _OrderDetailModel({this.id, @JsonKey(name: 'product_id') this.productId, this.name, this.price, this.image, this.qty, this.desc, @JsonKey(name: 'commission_type') this.commissionType, @JsonKey(name: 'commission_value') this.commissionValue, @JsonKey(name: 'commission_amount') this.commissionAmount, @JsonKey(name: 'attribute_variations') final  List<AttributeVariationModel>? attributeVariations}): _attributeVariations = attributeVariations;
  factory _OrderDetailModel.fromJson(Map<String, dynamic> json) => _$OrderDetailModelFromJson(json);

@override final  int? id;
@override@JsonKey(name: 'product_id') final  int? productId;
@override final  String? name;
@override final  int? price;
@override final  String? image;
@override final  int? qty;
@override final  String? desc;
@override@JsonKey(name: 'commission_type') final  CommissionTypeModel? commissionType;
@override@JsonKey(name: 'commission_value') final  int? commissionValue;
@override@JsonKey(name: 'commission_amount') final  int? commissionAmount;
 final  List<AttributeVariationModel>? _attributeVariations;
@override@JsonKey(name: 'attribute_variations') List<AttributeVariationModel>? get attributeVariations {
  final value = _attributeVariations;
  if (value == null) return null;
  if (_attributeVariations is EqualUnmodifiableListView) return _attributeVariations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of OrderDetailModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderDetailModelCopyWith<_OrderDetailModel> get copyWith => __$OrderDetailModelCopyWithImpl<_OrderDetailModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderDetailModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderDetailModel&&(identical(other.id, id) || other.id == id)&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.name, name) || other.name == name)&&(identical(other.price, price) || other.price == price)&&(identical(other.image, image) || other.image == image)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.desc, desc) || other.desc == desc)&&(identical(other.commissionType, commissionType) || other.commissionType == commissionType)&&(identical(other.commissionValue, commissionValue) || other.commissionValue == commissionValue)&&(identical(other.commissionAmount, commissionAmount) || other.commissionAmount == commissionAmount)&&const DeepCollectionEquality().equals(other._attributeVariations, _attributeVariations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,productId,name,price,image,qty,desc,commissionType,commissionValue,commissionAmount,const DeepCollectionEquality().hash(_attributeVariations));

@override
String toString() {
  return 'OrderDetailModel(id: $id, productId: $productId, name: $name, price: $price, image: $image, qty: $qty, desc: $desc, commissionType: $commissionType, commissionValue: $commissionValue, commissionAmount: $commissionAmount, attributeVariations: $attributeVariations)';
}


}

/// @nodoc
abstract mixin class _$OrderDetailModelCopyWith<$Res> implements $OrderDetailModelCopyWith<$Res> {
  factory _$OrderDetailModelCopyWith(_OrderDetailModel value, $Res Function(_OrderDetailModel) _then) = __$OrderDetailModelCopyWithImpl;
@override @useResult
$Res call({
 int? id,@JsonKey(name: 'product_id') int? productId, String? name, int? price, String? image, int? qty, String? desc,@JsonKey(name: 'commission_type') CommissionTypeModel? commissionType,@JsonKey(name: 'commission_value') int? commissionValue,@JsonKey(name: 'commission_amount') int? commissionAmount,@JsonKey(name: 'attribute_variations') List<AttributeVariationModel>? attributeVariations
});


@override $CommissionTypeModelCopyWith<$Res>? get commissionType;

}
/// @nodoc
class __$OrderDetailModelCopyWithImpl<$Res>
    implements _$OrderDetailModelCopyWith<$Res> {
  __$OrderDetailModelCopyWithImpl(this._self, this._then);

  final _OrderDetailModel _self;
  final $Res Function(_OrderDetailModel) _then;

/// Create a copy of OrderDetailModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? productId = freezed,Object? name = freezed,Object? price = freezed,Object? image = freezed,Object? qty = freezed,Object? desc = freezed,Object? commissionType = freezed,Object? commissionValue = freezed,Object? commissionAmount = freezed,Object? attributeVariations = freezed,}) {
  return _then(_OrderDetailModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,productId: freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,qty: freezed == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int?,desc: freezed == desc ? _self.desc : desc // ignore: cast_nullable_to_non_nullable
as String?,commissionType: freezed == commissionType ? _self.commissionType : commissionType // ignore: cast_nullable_to_non_nullable
as CommissionTypeModel?,commissionValue: freezed == commissionValue ? _self.commissionValue : commissionValue // ignore: cast_nullable_to_non_nullable
as int?,commissionAmount: freezed == commissionAmount ? _self.commissionAmount : commissionAmount // ignore: cast_nullable_to_non_nullable
as int?,attributeVariations: freezed == attributeVariations ? _self._attributeVariations : attributeVariations // ignore: cast_nullable_to_non_nullable
as List<AttributeVariationModel>?,
  ));
}

/// Create a copy of OrderDetailModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CommissionTypeModelCopyWith<$Res>? get commissionType {
    if (_self.commissionType == null) {
    return null;
  }

  return $CommissionTypeModelCopyWith<$Res>(_self.commissionType!, (value) {
    return _then(_self.copyWith(commissionType: value));
  });
}
}

// dart format on
