// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'commission_type_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CommissionTypeModel {

@JsonKey(fromJson: toIntFromDynamic) int? get value; String? get name;
/// Create a copy of CommissionTypeModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommissionTypeModelCopyWith<CommissionTypeModel> get copyWith => _$CommissionTypeModelCopyWithImpl<CommissionTypeModel>(this as CommissionTypeModel, _$identity);

  /// Serializes this CommissionTypeModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommissionTypeModel&&(identical(other.value, value) || other.value == value)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,value,name);

@override
String toString() {
  return 'CommissionTypeModel(value: $value, name: $name)';
}


}

/// @nodoc
abstract mixin class $CommissionTypeModelCopyWith<$Res>  {
  factory $CommissionTypeModelCopyWith(CommissionTypeModel value, $Res Function(CommissionTypeModel) _then) = _$CommissionTypeModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: toIntFromDynamic) int? value, String? name
});




}
/// @nodoc
class _$CommissionTypeModelCopyWithImpl<$Res>
    implements $CommissionTypeModelCopyWith<$Res> {
  _$CommissionTypeModelCopyWithImpl(this._self, this._then);

  final CommissionTypeModel _self;
  final $Res Function(CommissionTypeModel) _then;

/// Create a copy of CommissionTypeModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? value = freezed,Object? name = freezed,}) {
  return _then(_self.copyWith(
value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CommissionTypeModel].
extension CommissionTypeModelPatterns on CommissionTypeModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommissionTypeModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommissionTypeModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommissionTypeModel value)  $default,){
final _that = this;
switch (_that) {
case _CommissionTypeModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommissionTypeModel value)?  $default,){
final _that = this;
switch (_that) {
case _CommissionTypeModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: toIntFromDynamic)  int? value,  String? name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommissionTypeModel() when $default != null:
return $default(_that.value,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: toIntFromDynamic)  int? value,  String? name)  $default,) {final _that = this;
switch (_that) {
case _CommissionTypeModel():
return $default(_that.value,_that.name);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: toIntFromDynamic)  int? value,  String? name)?  $default,) {final _that = this;
switch (_that) {
case _CommissionTypeModel() when $default != null:
return $default(_that.value,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommissionTypeModel implements CommissionTypeModel {
   _CommissionTypeModel({@JsonKey(fromJson: toIntFromDynamic) required this.value, required this.name});
  factory _CommissionTypeModel.fromJson(Map<String, dynamic> json) => _$CommissionTypeModelFromJson(json);

@override@JsonKey(fromJson: toIntFromDynamic) final  int? value;
@override final  String? name;

/// Create a copy of CommissionTypeModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommissionTypeModelCopyWith<_CommissionTypeModel> get copyWith => __$CommissionTypeModelCopyWithImpl<_CommissionTypeModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommissionTypeModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommissionTypeModel&&(identical(other.value, value) || other.value == value)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,value,name);

@override
String toString() {
  return 'CommissionTypeModel(value: $value, name: $name)';
}


}

/// @nodoc
abstract mixin class _$CommissionTypeModelCopyWith<$Res> implements $CommissionTypeModelCopyWith<$Res> {
  factory _$CommissionTypeModelCopyWith(_CommissionTypeModel value, $Res Function(_CommissionTypeModel) _then) = __$CommissionTypeModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: toIntFromDynamic) int? value, String? name
});




}
/// @nodoc
class __$CommissionTypeModelCopyWithImpl<$Res>
    implements _$CommissionTypeModelCopyWith<$Res> {
  __$CommissionTypeModelCopyWithImpl(this._self, this._then);

  final _CommissionTypeModel _self;
  final $Res Function(_CommissionTypeModel) _then;

/// Create a copy of CommissionTypeModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? value = freezed,Object? name = freezed,}) {
  return _then(_CommissionTypeModel(
value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as int?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
