// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'variation_item_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VariationItemModel {

@JsonKey(fromJson: toIntFromDynamic) int? get variationId; String? get variationName;@JsonKey(fromJson: toIntFromDynamic) int? get totalOrders;@JsonKey(fromJson: toIntFromDynamic) int? get totalAmount;
/// Create a copy of VariationItemModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VariationItemModelCopyWith<VariationItemModel> get copyWith => _$VariationItemModelCopyWithImpl<VariationItemModel>(this as VariationItemModel, _$identity);

  /// Serializes this VariationItemModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VariationItemModel&&(identical(other.variationId, variationId) || other.variationId == variationId)&&(identical(other.variationName, variationName) || other.variationName == variationName)&&(identical(other.totalOrders, totalOrders) || other.totalOrders == totalOrders)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,variationId,variationName,totalOrders,totalAmount);

@override
String toString() {
  return 'VariationItemModel(variationId: $variationId, variationName: $variationName, totalOrders: $totalOrders, totalAmount: $totalAmount)';
}


}

/// @nodoc
abstract mixin class $VariationItemModelCopyWith<$Res>  {
  factory $VariationItemModelCopyWith(VariationItemModel value, $Res Function(VariationItemModel) _then) = _$VariationItemModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: toIntFromDynamic) int? variationId, String? variationName,@JsonKey(fromJson: toIntFromDynamic) int? totalOrders,@JsonKey(fromJson: toIntFromDynamic) int? totalAmount
});




}
/// @nodoc
class _$VariationItemModelCopyWithImpl<$Res>
    implements $VariationItemModelCopyWith<$Res> {
  _$VariationItemModelCopyWithImpl(this._self, this._then);

  final VariationItemModel _self;
  final $Res Function(VariationItemModel) _then;

/// Create a copy of VariationItemModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? variationId = freezed,Object? variationName = freezed,Object? totalOrders = freezed,Object? totalAmount = freezed,}) {
  return _then(_self.copyWith(
variationId: freezed == variationId ? _self.variationId : variationId // ignore: cast_nullable_to_non_nullable
as int?,variationName: freezed == variationName ? _self.variationName : variationName // ignore: cast_nullable_to_non_nullable
as String?,totalOrders: freezed == totalOrders ? _self.totalOrders : totalOrders // ignore: cast_nullable_to_non_nullable
as int?,totalAmount: freezed == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [VariationItemModel].
extension VariationItemModelPatterns on VariationItemModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VariationItemModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VariationItemModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VariationItemModel value)  $default,){
final _that = this;
switch (_that) {
case _VariationItemModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VariationItemModel value)?  $default,){
final _that = this;
switch (_that) {
case _VariationItemModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: toIntFromDynamic)  int? variationId,  String? variationName, @JsonKey(fromJson: toIntFromDynamic)  int? totalOrders, @JsonKey(fromJson: toIntFromDynamic)  int? totalAmount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VariationItemModel() when $default != null:
return $default(_that.variationId,_that.variationName,_that.totalOrders,_that.totalAmount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: toIntFromDynamic)  int? variationId,  String? variationName, @JsonKey(fromJson: toIntFromDynamic)  int? totalOrders, @JsonKey(fromJson: toIntFromDynamic)  int? totalAmount)  $default,) {final _that = this;
switch (_that) {
case _VariationItemModel():
return $default(_that.variationId,_that.variationName,_that.totalOrders,_that.totalAmount);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: toIntFromDynamic)  int? variationId,  String? variationName, @JsonKey(fromJson: toIntFromDynamic)  int? totalOrders, @JsonKey(fromJson: toIntFromDynamic)  int? totalAmount)?  $default,) {final _that = this;
switch (_that) {
case _VariationItemModel() when $default != null:
return $default(_that.variationId,_that.variationName,_that.totalOrders,_that.totalAmount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VariationItemModel implements VariationItemModel {
   _VariationItemModel({@JsonKey(fromJson: toIntFromDynamic) required this.variationId, required this.variationName, @JsonKey(fromJson: toIntFromDynamic) required this.totalOrders, @JsonKey(fromJson: toIntFromDynamic) required this.totalAmount});
  factory _VariationItemModel.fromJson(Map<String, dynamic> json) => _$VariationItemModelFromJson(json);

@override@JsonKey(fromJson: toIntFromDynamic) final  int? variationId;
@override final  String? variationName;
@override@JsonKey(fromJson: toIntFromDynamic) final  int? totalOrders;
@override@JsonKey(fromJson: toIntFromDynamic) final  int? totalAmount;

/// Create a copy of VariationItemModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VariationItemModelCopyWith<_VariationItemModel> get copyWith => __$VariationItemModelCopyWithImpl<_VariationItemModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VariationItemModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VariationItemModel&&(identical(other.variationId, variationId) || other.variationId == variationId)&&(identical(other.variationName, variationName) || other.variationName == variationName)&&(identical(other.totalOrders, totalOrders) || other.totalOrders == totalOrders)&&(identical(other.totalAmount, totalAmount) || other.totalAmount == totalAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,variationId,variationName,totalOrders,totalAmount);

@override
String toString() {
  return 'VariationItemModel(variationId: $variationId, variationName: $variationName, totalOrders: $totalOrders, totalAmount: $totalAmount)';
}


}

/// @nodoc
abstract mixin class _$VariationItemModelCopyWith<$Res> implements $VariationItemModelCopyWith<$Res> {
  factory _$VariationItemModelCopyWith(_VariationItemModel value, $Res Function(_VariationItemModel) _then) = __$VariationItemModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: toIntFromDynamic) int? variationId, String? variationName,@JsonKey(fromJson: toIntFromDynamic) int? totalOrders,@JsonKey(fromJson: toIntFromDynamic) int? totalAmount
});




}
/// @nodoc
class __$VariationItemModelCopyWithImpl<$Res>
    implements _$VariationItemModelCopyWith<$Res> {
  __$VariationItemModelCopyWithImpl(this._self, this._then);

  final _VariationItemModel _self;
  final $Res Function(_VariationItemModel) _then;

/// Create a copy of VariationItemModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? variationId = freezed,Object? variationName = freezed,Object? totalOrders = freezed,Object? totalAmount = freezed,}) {
  return _then(_VariationItemModel(
variationId: freezed == variationId ? _self.variationId : variationId // ignore: cast_nullable_to_non_nullable
as int?,variationName: freezed == variationName ? _self.variationName : variationName // ignore: cast_nullable_to_non_nullable
as String?,totalOrders: freezed == totalOrders ? _self.totalOrders : totalOrders // ignore: cast_nullable_to_non_nullable
as int?,totalAmount: freezed == totalAmount ? _self.totalAmount : totalAmount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
