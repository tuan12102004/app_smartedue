// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'email_phone_exist_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EmailPhoneExistModel {

 bool get emailExists; bool get phoneExists;
/// Create a copy of EmailPhoneExistModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EmailPhoneExistModelCopyWith<EmailPhoneExistModel> get copyWith => _$EmailPhoneExistModelCopyWithImpl<EmailPhoneExistModel>(this as EmailPhoneExistModel, _$identity);

  /// Serializes this EmailPhoneExistModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmailPhoneExistModel&&(identical(other.emailExists, emailExists) || other.emailExists == emailExists)&&(identical(other.phoneExists, phoneExists) || other.phoneExists == phoneExists));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,emailExists,phoneExists);

@override
String toString() {
  return 'EmailPhoneExistModel(emailExists: $emailExists, phoneExists: $phoneExists)';
}


}

/// @nodoc
abstract mixin class $EmailPhoneExistModelCopyWith<$Res>  {
  factory $EmailPhoneExistModelCopyWith(EmailPhoneExistModel value, $Res Function(EmailPhoneExistModel) _then) = _$EmailPhoneExistModelCopyWithImpl;
@useResult
$Res call({
 bool emailExists, bool phoneExists
});




}
/// @nodoc
class _$EmailPhoneExistModelCopyWithImpl<$Res>
    implements $EmailPhoneExistModelCopyWith<$Res> {
  _$EmailPhoneExistModelCopyWithImpl(this._self, this._then);

  final EmailPhoneExistModel _self;
  final $Res Function(EmailPhoneExistModel) _then;

/// Create a copy of EmailPhoneExistModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? emailExists = null,Object? phoneExists = null,}) {
  return _then(_self.copyWith(
emailExists: null == emailExists ? _self.emailExists : emailExists // ignore: cast_nullable_to_non_nullable
as bool,phoneExists: null == phoneExists ? _self.phoneExists : phoneExists // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [EmailPhoneExistModel].
extension EmailPhoneExistModelPatterns on EmailPhoneExistModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EmailPhoneExistModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EmailPhoneExistModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EmailPhoneExistModel value)  $default,){
final _that = this;
switch (_that) {
case _EmailPhoneExistModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EmailPhoneExistModel value)?  $default,){
final _that = this;
switch (_that) {
case _EmailPhoneExistModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool emailExists,  bool phoneExists)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EmailPhoneExistModel() when $default != null:
return $default(_that.emailExists,_that.phoneExists);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool emailExists,  bool phoneExists)  $default,) {final _that = this;
switch (_that) {
case _EmailPhoneExistModel():
return $default(_that.emailExists,_that.phoneExists);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool emailExists,  bool phoneExists)?  $default,) {final _that = this;
switch (_that) {
case _EmailPhoneExistModel() when $default != null:
return $default(_that.emailExists,_that.phoneExists);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EmailPhoneExistModel implements EmailPhoneExistModel {
  const _EmailPhoneExistModel({required this.emailExists, required this.phoneExists});
  factory _EmailPhoneExistModel.fromJson(Map<String, dynamic> json) => _$EmailPhoneExistModelFromJson(json);

@override final  bool emailExists;
@override final  bool phoneExists;

/// Create a copy of EmailPhoneExistModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EmailPhoneExistModelCopyWith<_EmailPhoneExistModel> get copyWith => __$EmailPhoneExistModelCopyWithImpl<_EmailPhoneExistModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EmailPhoneExistModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EmailPhoneExistModel&&(identical(other.emailExists, emailExists) || other.emailExists == emailExists)&&(identical(other.phoneExists, phoneExists) || other.phoneExists == phoneExists));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,emailExists,phoneExists);

@override
String toString() {
  return 'EmailPhoneExistModel(emailExists: $emailExists, phoneExists: $phoneExists)';
}


}

/// @nodoc
abstract mixin class _$EmailPhoneExistModelCopyWith<$Res> implements $EmailPhoneExistModelCopyWith<$Res> {
  factory _$EmailPhoneExistModelCopyWith(_EmailPhoneExistModel value, $Res Function(_EmailPhoneExistModel) _then) = __$EmailPhoneExistModelCopyWithImpl;
@override @useResult
$Res call({
 bool emailExists, bool phoneExists
});




}
/// @nodoc
class __$EmailPhoneExistModelCopyWithImpl<$Res>
    implements _$EmailPhoneExistModelCopyWith<$Res> {
  __$EmailPhoneExistModelCopyWithImpl(this._self, this._then);

  final _EmailPhoneExistModel _self;
  final $Res Function(_EmailPhoneExistModel) _then;

/// Create a copy of EmailPhoneExistModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? emailExists = null,Object? phoneExists = null,}) {
  return _then(_EmailPhoneExistModel(
emailExists: null == emailExists ? _self.emailExists : emailExists // ignore: cast_nullable_to_non_nullable
as bool,phoneExists: null == phoneExists ? _self.phoneExists : phoneExists // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
