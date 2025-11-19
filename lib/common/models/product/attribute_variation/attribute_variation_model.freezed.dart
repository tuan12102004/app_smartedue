// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attribute_variation_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AttributeVariationModel {

@JsonKey(fromJson: toIntFromDynamic) int? get id; String? get name;@JsonKey(fromJson: toIntFromDynamic) int? get attributeId;
/// Create a copy of AttributeVariationModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttributeVariationModelCopyWith<AttributeVariationModel> get copyWith => _$AttributeVariationModelCopyWithImpl<AttributeVariationModel>(this as AttributeVariationModel, _$identity);

  /// Serializes this AttributeVariationModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttributeVariationModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.attributeId, attributeId) || other.attributeId == attributeId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,attributeId);

@override
String toString() {
  return 'AttributeVariationModel(id: $id, name: $name, attributeId: $attributeId)';
}


}

/// @nodoc
abstract mixin class $AttributeVariationModelCopyWith<$Res>  {
  factory $AttributeVariationModelCopyWith(AttributeVariationModel value, $Res Function(AttributeVariationModel) _then) = _$AttributeVariationModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: toIntFromDynamic) int? id, String? name,@JsonKey(fromJson: toIntFromDynamic) int? attributeId
});




}
/// @nodoc
class _$AttributeVariationModelCopyWithImpl<$Res>
    implements $AttributeVariationModelCopyWith<$Res> {
  _$AttributeVariationModelCopyWithImpl(this._self, this._then);

  final AttributeVariationModel _self;
  final $Res Function(AttributeVariationModel) _then;

/// Create a copy of AttributeVariationModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = freezed,Object? attributeId = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,attributeId: freezed == attributeId ? _self.attributeId : attributeId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [AttributeVariationModel].
extension AttributeVariationModelPatterns on AttributeVariationModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AttributeVariationModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AttributeVariationModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AttributeVariationModel value)  $default,){
final _that = this;
switch (_that) {
case _AttributeVariationModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AttributeVariationModel value)?  $default,){
final _that = this;
switch (_that) {
case _AttributeVariationModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: toIntFromDynamic)  int? id,  String? name, @JsonKey(fromJson: toIntFromDynamic)  int? attributeId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AttributeVariationModel() when $default != null:
return $default(_that.id,_that.name,_that.attributeId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: toIntFromDynamic)  int? id,  String? name, @JsonKey(fromJson: toIntFromDynamic)  int? attributeId)  $default,) {final _that = this;
switch (_that) {
case _AttributeVariationModel():
return $default(_that.id,_that.name,_that.attributeId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: toIntFromDynamic)  int? id,  String? name, @JsonKey(fromJson: toIntFromDynamic)  int? attributeId)?  $default,) {final _that = this;
switch (_that) {
case _AttributeVariationModel() when $default != null:
return $default(_that.id,_that.name,_that.attributeId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AttributeVariationModel implements AttributeVariationModel {
   _AttributeVariationModel({@JsonKey(fromJson: toIntFromDynamic) required this.id, required this.name, @JsonKey(fromJson: toIntFromDynamic) required this.attributeId});
  factory _AttributeVariationModel.fromJson(Map<String, dynamic> json) => _$AttributeVariationModelFromJson(json);

@override@JsonKey(fromJson: toIntFromDynamic) final  int? id;
@override final  String? name;
@override@JsonKey(fromJson: toIntFromDynamic) final  int? attributeId;

/// Create a copy of AttributeVariationModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AttributeVariationModelCopyWith<_AttributeVariationModel> get copyWith => __$AttributeVariationModelCopyWithImpl<_AttributeVariationModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AttributeVariationModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AttributeVariationModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.attributeId, attributeId) || other.attributeId == attributeId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,attributeId);

@override
String toString() {
  return 'AttributeVariationModel(id: $id, name: $name, attributeId: $attributeId)';
}


}

/// @nodoc
abstract mixin class _$AttributeVariationModelCopyWith<$Res> implements $AttributeVariationModelCopyWith<$Res> {
  factory _$AttributeVariationModelCopyWith(_AttributeVariationModel value, $Res Function(_AttributeVariationModel) _then) = __$AttributeVariationModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: toIntFromDynamic) int? id, String? name,@JsonKey(fromJson: toIntFromDynamic) int? attributeId
});




}
/// @nodoc
class __$AttributeVariationModelCopyWithImpl<$Res>
    implements _$AttributeVariationModelCopyWith<$Res> {
  __$AttributeVariationModelCopyWithImpl(this._self, this._then);

  final _AttributeVariationModel _self;
  final $Res Function(_AttributeVariationModel) _then;

/// Create a copy of AttributeVariationModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = freezed,Object? attributeId = freezed,}) {
  return _then(_AttributeVariationModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,attributeId: freezed == attributeId ? _self.attributeId : attributeId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
