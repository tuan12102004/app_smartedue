// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'statistic_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StatisticModel {

@JsonKey(fromJson: toIntFromDynamic) int? get totalCustomers;@JsonKey(fromJson: toIntFromDynamic) int? get totalOrders; List<VariationItemModel> get orderStatsByVariation;
/// Create a copy of StatisticModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatisticModelCopyWith<StatisticModel> get copyWith => _$StatisticModelCopyWithImpl<StatisticModel>(this as StatisticModel, _$identity);

  /// Serializes this StatisticModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatisticModel&&(identical(other.totalCustomers, totalCustomers) || other.totalCustomers == totalCustomers)&&(identical(other.totalOrders, totalOrders) || other.totalOrders == totalOrders)&&const DeepCollectionEquality().equals(other.orderStatsByVariation, orderStatsByVariation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,totalCustomers,totalOrders,const DeepCollectionEquality().hash(orderStatsByVariation));

@override
String toString() {
  return 'StatisticModel(totalCustomers: $totalCustomers, totalOrders: $totalOrders, orderStatsByVariation: $orderStatsByVariation)';
}


}

/// @nodoc
abstract mixin class $StatisticModelCopyWith<$Res>  {
  factory $StatisticModelCopyWith(StatisticModel value, $Res Function(StatisticModel) _then) = _$StatisticModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: toIntFromDynamic) int? totalCustomers,@JsonKey(fromJson: toIntFromDynamic) int? totalOrders, List<VariationItemModel> orderStatsByVariation
});




}
/// @nodoc
class _$StatisticModelCopyWithImpl<$Res>
    implements $StatisticModelCopyWith<$Res> {
  _$StatisticModelCopyWithImpl(this._self, this._then);

  final StatisticModel _self;
  final $Res Function(StatisticModel) _then;

/// Create a copy of StatisticModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalCustomers = freezed,Object? totalOrders = freezed,Object? orderStatsByVariation = null,}) {
  return _then(_self.copyWith(
totalCustomers: freezed == totalCustomers ? _self.totalCustomers : totalCustomers // ignore: cast_nullable_to_non_nullable
as int?,totalOrders: freezed == totalOrders ? _self.totalOrders : totalOrders // ignore: cast_nullable_to_non_nullable
as int?,orderStatsByVariation: null == orderStatsByVariation ? _self.orderStatsByVariation : orderStatsByVariation // ignore: cast_nullable_to_non_nullable
as List<VariationItemModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [StatisticModel].
extension StatisticModelPatterns on StatisticModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatisticModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatisticModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatisticModel value)  $default,){
final _that = this;
switch (_that) {
case _StatisticModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatisticModel value)?  $default,){
final _that = this;
switch (_that) {
case _StatisticModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: toIntFromDynamic)  int? totalCustomers, @JsonKey(fromJson: toIntFromDynamic)  int? totalOrders,  List<VariationItemModel> orderStatsByVariation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatisticModel() when $default != null:
return $default(_that.totalCustomers,_that.totalOrders,_that.orderStatsByVariation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: toIntFromDynamic)  int? totalCustomers, @JsonKey(fromJson: toIntFromDynamic)  int? totalOrders,  List<VariationItemModel> orderStatsByVariation)  $default,) {final _that = this;
switch (_that) {
case _StatisticModel():
return $default(_that.totalCustomers,_that.totalOrders,_that.orderStatsByVariation);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: toIntFromDynamic)  int? totalCustomers, @JsonKey(fromJson: toIntFromDynamic)  int? totalOrders,  List<VariationItemModel> orderStatsByVariation)?  $default,) {final _that = this;
switch (_that) {
case _StatisticModel() when $default != null:
return $default(_that.totalCustomers,_that.totalOrders,_that.orderStatsByVariation);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StatisticModel implements StatisticModel {
   _StatisticModel({@JsonKey(fromJson: toIntFromDynamic) required this.totalCustomers, @JsonKey(fromJson: toIntFromDynamic) required this.totalOrders, required final  List<VariationItemModel> orderStatsByVariation}): _orderStatsByVariation = orderStatsByVariation;
  factory _StatisticModel.fromJson(Map<String, dynamic> json) => _$StatisticModelFromJson(json);

@override@JsonKey(fromJson: toIntFromDynamic) final  int? totalCustomers;
@override@JsonKey(fromJson: toIntFromDynamic) final  int? totalOrders;
 final  List<VariationItemModel> _orderStatsByVariation;
@override List<VariationItemModel> get orderStatsByVariation {
  if (_orderStatsByVariation is EqualUnmodifiableListView) return _orderStatsByVariation;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_orderStatsByVariation);
}


/// Create a copy of StatisticModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatisticModelCopyWith<_StatisticModel> get copyWith => __$StatisticModelCopyWithImpl<_StatisticModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StatisticModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatisticModel&&(identical(other.totalCustomers, totalCustomers) || other.totalCustomers == totalCustomers)&&(identical(other.totalOrders, totalOrders) || other.totalOrders == totalOrders)&&const DeepCollectionEquality().equals(other._orderStatsByVariation, _orderStatsByVariation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,totalCustomers,totalOrders,const DeepCollectionEquality().hash(_orderStatsByVariation));

@override
String toString() {
  return 'StatisticModel(totalCustomers: $totalCustomers, totalOrders: $totalOrders, orderStatsByVariation: $orderStatsByVariation)';
}


}

/// @nodoc
abstract mixin class _$StatisticModelCopyWith<$Res> implements $StatisticModelCopyWith<$Res> {
  factory _$StatisticModelCopyWith(_StatisticModel value, $Res Function(_StatisticModel) _then) = __$StatisticModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: toIntFromDynamic) int? totalCustomers,@JsonKey(fromJson: toIntFromDynamic) int? totalOrders, List<VariationItemModel> orderStatsByVariation
});




}
/// @nodoc
class __$StatisticModelCopyWithImpl<$Res>
    implements _$StatisticModelCopyWith<$Res> {
  __$StatisticModelCopyWithImpl(this._self, this._then);

  final _StatisticModel _self;
  final $Res Function(_StatisticModel) _then;

/// Create a copy of StatisticModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalCustomers = freezed,Object? totalOrders = freezed,Object? orderStatsByVariation = null,}) {
  return _then(_StatisticModel(
totalCustomers: freezed == totalCustomers ? _self.totalCustomers : totalCustomers // ignore: cast_nullable_to_non_nullable
as int?,totalOrders: freezed == totalOrders ? _self.totalOrders : totalOrders // ignore: cast_nullable_to_non_nullable
as int?,orderStatsByVariation: null == orderStatsByVariation ? _self._orderStatsByVariation : orderStatsByVariation // ignore: cast_nullable_to_non_nullable
as List<VariationItemModel>,
  ));
}


}

// dart format on
