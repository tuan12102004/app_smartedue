// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'customer_category_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CustomerCategoryModel {

 int? get id; String? get code; String? get name; String? get description;
/// Create a copy of CustomerCategoryModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomerCategoryModelCopyWith<CustomerCategoryModel> get copyWith => _$CustomerCategoryModelCopyWithImpl<CustomerCategoryModel>(this as CustomerCategoryModel, _$identity);

  /// Serializes this CustomerCategoryModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerCategoryModel&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,code,name,description);

@override
String toString() {
  return 'CustomerCategoryModel(id: $id, code: $code, name: $name, description: $description)';
}


}

/// @nodoc
abstract mixin class $CustomerCategoryModelCopyWith<$Res>  {
  factory $CustomerCategoryModelCopyWith(CustomerCategoryModel value, $Res Function(CustomerCategoryModel) _then) = _$CustomerCategoryModelCopyWithImpl;
@useResult
$Res call({
 int? id, String? code, String? name, String? description
});




}
/// @nodoc
class _$CustomerCategoryModelCopyWithImpl<$Res>
    implements $CustomerCategoryModelCopyWith<$Res> {
  _$CustomerCategoryModelCopyWithImpl(this._self, this._then);

  final CustomerCategoryModel _self;
  final $Res Function(CustomerCategoryModel) _then;

/// Create a copy of CustomerCategoryModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? code = freezed,Object? name = freezed,Object? description = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CustomerCategoryModel].
extension CustomerCategoryModelPatterns on CustomerCategoryModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomerCategoryModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomerCategoryModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomerCategoryModel value)  $default,){
final _that = this;
switch (_that) {
case _CustomerCategoryModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomerCategoryModel value)?  $default,){
final _that = this;
switch (_that) {
case _CustomerCategoryModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  String? code,  String? name,  String? description)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomerCategoryModel() when $default != null:
return $default(_that.id,_that.code,_that.name,_that.description);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  String? code,  String? name,  String? description)  $default,) {final _that = this;
switch (_that) {
case _CustomerCategoryModel():
return $default(_that.id,_that.code,_that.name,_that.description);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  String? code,  String? name,  String? description)?  $default,) {final _that = this;
switch (_that) {
case _CustomerCategoryModel() when $default != null:
return $default(_that.id,_that.code,_that.name,_that.description);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CustomerCategoryModel implements CustomerCategoryModel {
   _CustomerCategoryModel({required this.id, required this.code, required this.name, required this.description});
  factory _CustomerCategoryModel.fromJson(Map<String, dynamic> json) => _$CustomerCategoryModelFromJson(json);

@override final  int? id;
@override final  String? code;
@override final  String? name;
@override final  String? description;

/// Create a copy of CustomerCategoryModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomerCategoryModelCopyWith<_CustomerCategoryModel> get copyWith => __$CustomerCategoryModelCopyWithImpl<_CustomerCategoryModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CustomerCategoryModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomerCategoryModel&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,code,name,description);

@override
String toString() {
  return 'CustomerCategoryModel(id: $id, code: $code, name: $name, description: $description)';
}


}

/// @nodoc
abstract mixin class _$CustomerCategoryModelCopyWith<$Res> implements $CustomerCategoryModelCopyWith<$Res> {
  factory _$CustomerCategoryModelCopyWith(_CustomerCategoryModel value, $Res Function(_CustomerCategoryModel) _then) = __$CustomerCategoryModelCopyWithImpl;
@override @useResult
$Res call({
 int? id, String? code, String? name, String? description
});




}
/// @nodoc
class __$CustomerCategoryModelCopyWithImpl<$Res>
    implements _$CustomerCategoryModelCopyWith<$Res> {
  __$CustomerCategoryModelCopyWithImpl(this._self, this._then);

  final _CustomerCategoryModel _self;
  final $Res Function(_CustomerCategoryModel) _then;

/// Create a copy of CustomerCategoryModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? code = freezed,Object? name = freezed,Object? description = freezed,}) {
  return _then(_CustomerCategoryModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
