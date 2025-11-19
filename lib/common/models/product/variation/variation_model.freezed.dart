// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'variation_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VariationModel {

@JsonKey(fromJson: toIntFromDynamic) int? get id;@JsonKey(fromJson: toDoubleFromDynamic) double? get promotionPrice; String? get image; CommissionTypeModel? get commissionType;@JsonKey(fromJson: toDoubleFromDynamic) double? get commissionValue; List<AttributeVariationModel> get attributeVariations;
/// Create a copy of VariationModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VariationModelCopyWith<VariationModel> get copyWith => _$VariationModelCopyWithImpl<VariationModel>(this as VariationModel, _$identity);

  /// Serializes this VariationModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VariationModel&&(identical(other.id, id) || other.id == id)&&(identical(other.promotionPrice, promotionPrice) || other.promotionPrice == promotionPrice)&&(identical(other.image, image) || other.image == image)&&(identical(other.commissionType, commissionType) || other.commissionType == commissionType)&&(identical(other.commissionValue, commissionValue) || other.commissionValue == commissionValue)&&const DeepCollectionEquality().equals(other.attributeVariations, attributeVariations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,promotionPrice,image,commissionType,commissionValue,const DeepCollectionEquality().hash(attributeVariations));

@override
String toString() {
  return 'VariationModel(id: $id, promotionPrice: $promotionPrice, image: $image, commissionType: $commissionType, commissionValue: $commissionValue, attributeVariations: $attributeVariations)';
}


}

/// @nodoc
abstract mixin class $VariationModelCopyWith<$Res>  {
  factory $VariationModelCopyWith(VariationModel value, $Res Function(VariationModel) _then) = _$VariationModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: toIntFromDynamic) int? id,@JsonKey(fromJson: toDoubleFromDynamic) double? promotionPrice, String? image, CommissionTypeModel? commissionType,@JsonKey(fromJson: toDoubleFromDynamic) double? commissionValue, List<AttributeVariationModel> attributeVariations
});


$CommissionTypeModelCopyWith<$Res>? get commissionType;

}
/// @nodoc
class _$VariationModelCopyWithImpl<$Res>
    implements $VariationModelCopyWith<$Res> {
  _$VariationModelCopyWithImpl(this._self, this._then);

  final VariationModel _self;
  final $Res Function(VariationModel) _then;

/// Create a copy of VariationModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? promotionPrice = freezed,Object? image = freezed,Object? commissionType = freezed,Object? commissionValue = freezed,Object? attributeVariations = null,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,promotionPrice: freezed == promotionPrice ? _self.promotionPrice : promotionPrice // ignore: cast_nullable_to_non_nullable
as double?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,commissionType: freezed == commissionType ? _self.commissionType : commissionType // ignore: cast_nullable_to_non_nullable
as CommissionTypeModel?,commissionValue: freezed == commissionValue ? _self.commissionValue : commissionValue // ignore: cast_nullable_to_non_nullable
as double?,attributeVariations: null == attributeVariations ? _self.attributeVariations : attributeVariations // ignore: cast_nullable_to_non_nullable
as List<AttributeVariationModel>,
  ));
}
/// Create a copy of VariationModel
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


/// Adds pattern-matching-related methods to [VariationModel].
extension VariationModelPatterns on VariationModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VariationModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VariationModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VariationModel value)  $default,){
final _that = this;
switch (_that) {
case _VariationModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VariationModel value)?  $default,){
final _that = this;
switch (_that) {
case _VariationModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: toIntFromDynamic)  int? id, @JsonKey(fromJson: toDoubleFromDynamic)  double? promotionPrice,  String? image,  CommissionTypeModel? commissionType, @JsonKey(fromJson: toDoubleFromDynamic)  double? commissionValue,  List<AttributeVariationModel> attributeVariations)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VariationModel() when $default != null:
return $default(_that.id,_that.promotionPrice,_that.image,_that.commissionType,_that.commissionValue,_that.attributeVariations);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: toIntFromDynamic)  int? id, @JsonKey(fromJson: toDoubleFromDynamic)  double? promotionPrice,  String? image,  CommissionTypeModel? commissionType, @JsonKey(fromJson: toDoubleFromDynamic)  double? commissionValue,  List<AttributeVariationModel> attributeVariations)  $default,) {final _that = this;
switch (_that) {
case _VariationModel():
return $default(_that.id,_that.promotionPrice,_that.image,_that.commissionType,_that.commissionValue,_that.attributeVariations);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: toIntFromDynamic)  int? id, @JsonKey(fromJson: toDoubleFromDynamic)  double? promotionPrice,  String? image,  CommissionTypeModel? commissionType, @JsonKey(fromJson: toDoubleFromDynamic)  double? commissionValue,  List<AttributeVariationModel> attributeVariations)?  $default,) {final _that = this;
switch (_that) {
case _VariationModel() when $default != null:
return $default(_that.id,_that.promotionPrice,_that.image,_that.commissionType,_that.commissionValue,_that.attributeVariations);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VariationModel implements VariationModel {
   _VariationModel({@JsonKey(fromJson: toIntFromDynamic) required this.id, @JsonKey(fromJson: toDoubleFromDynamic) required this.promotionPrice, required this.image, required this.commissionType, @JsonKey(fromJson: toDoubleFromDynamic) required this.commissionValue, required final  List<AttributeVariationModel> attributeVariations}): _attributeVariations = attributeVariations;
  factory _VariationModel.fromJson(Map<String, dynamic> json) => _$VariationModelFromJson(json);

@override@JsonKey(fromJson: toIntFromDynamic) final  int? id;
@override@JsonKey(fromJson: toDoubleFromDynamic) final  double? promotionPrice;
@override final  String? image;
@override final  CommissionTypeModel? commissionType;
@override@JsonKey(fromJson: toDoubleFromDynamic) final  double? commissionValue;
 final  List<AttributeVariationModel> _attributeVariations;
@override List<AttributeVariationModel> get attributeVariations {
  if (_attributeVariations is EqualUnmodifiableListView) return _attributeVariations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_attributeVariations);
}


/// Create a copy of VariationModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VariationModelCopyWith<_VariationModel> get copyWith => __$VariationModelCopyWithImpl<_VariationModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VariationModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VariationModel&&(identical(other.id, id) || other.id == id)&&(identical(other.promotionPrice, promotionPrice) || other.promotionPrice == promotionPrice)&&(identical(other.image, image) || other.image == image)&&(identical(other.commissionType, commissionType) || other.commissionType == commissionType)&&(identical(other.commissionValue, commissionValue) || other.commissionValue == commissionValue)&&const DeepCollectionEquality().equals(other._attributeVariations, _attributeVariations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,promotionPrice,image,commissionType,commissionValue,const DeepCollectionEquality().hash(_attributeVariations));

@override
String toString() {
  return 'VariationModel(id: $id, promotionPrice: $promotionPrice, image: $image, commissionType: $commissionType, commissionValue: $commissionValue, attributeVariations: $attributeVariations)';
}


}

/// @nodoc
abstract mixin class _$VariationModelCopyWith<$Res> implements $VariationModelCopyWith<$Res> {
  factory _$VariationModelCopyWith(_VariationModel value, $Res Function(_VariationModel) _then) = __$VariationModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: toIntFromDynamic) int? id,@JsonKey(fromJson: toDoubleFromDynamic) double? promotionPrice, String? image, CommissionTypeModel? commissionType,@JsonKey(fromJson: toDoubleFromDynamic) double? commissionValue, List<AttributeVariationModel> attributeVariations
});


@override $CommissionTypeModelCopyWith<$Res>? get commissionType;

}
/// @nodoc
class __$VariationModelCopyWithImpl<$Res>
    implements _$VariationModelCopyWith<$Res> {
  __$VariationModelCopyWithImpl(this._self, this._then);

  final _VariationModel _self;
  final $Res Function(_VariationModel) _then;

/// Create a copy of VariationModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? promotionPrice = freezed,Object? image = freezed,Object? commissionType = freezed,Object? commissionValue = freezed,Object? attributeVariations = null,}) {
  return _then(_VariationModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,promotionPrice: freezed == promotionPrice ? _self.promotionPrice : promotionPrice // ignore: cast_nullable_to_non_nullable
as double?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,commissionType: freezed == commissionType ? _self.commissionType : commissionType // ignore: cast_nullable_to_non_nullable
as CommissionTypeModel?,commissionValue: freezed == commissionValue ? _self.commissionValue : commissionValue // ignore: cast_nullable_to_non_nullable
as double?,attributeVariations: null == attributeVariations ? _self._attributeVariations : attributeVariations // ignore: cast_nullable_to_non_nullable
as List<AttributeVariationModel>,
  ));
}

/// Create a copy of VariationModel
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
