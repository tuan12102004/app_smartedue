// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'email_phone_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EmailPhoneModel {

@JsonKey(name: 'email_exists') bool get emailExists;@JsonKey(name: 'phone_exists') bool get phoneExists;
/// Create a copy of EmailPhoneModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EmailPhoneModelCopyWith<EmailPhoneModel> get copyWith => _$EmailPhoneModelCopyWithImpl<EmailPhoneModel>(this as EmailPhoneModel, _$identity);

  /// Serializes this EmailPhoneModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmailPhoneModel&&(identical(other.emailExists, emailExists) || other.emailExists == emailExists)&&(identical(other.phoneExists, phoneExists) || other.phoneExists == phoneExists));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,emailExists,phoneExists);

@override
String toString() {
  return 'EmailPhoneModel(emailExists: $emailExists, phoneExists: $phoneExists)';
}


}

/// @nodoc
abstract mixin class $EmailPhoneModelCopyWith<$Res>  {
  factory $EmailPhoneModelCopyWith(EmailPhoneModel value, $Res Function(EmailPhoneModel) _then) = _$EmailPhoneModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'email_exists') bool emailExists,@JsonKey(name: 'phone_exists') bool phoneExists
});




}
/// @nodoc
class _$EmailPhoneModelCopyWithImpl<$Res>
    implements $EmailPhoneModelCopyWith<$Res> {
  _$EmailPhoneModelCopyWithImpl(this._self, this._then);

  final EmailPhoneModel _self;
  final $Res Function(EmailPhoneModel) _then;

/// Create a copy of EmailPhoneModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? emailExists = null,Object? phoneExists = null,}) {
  return _then(_self.copyWith(
emailExists: null == emailExists ? _self.emailExists : emailExists // ignore: cast_nullable_to_non_nullable
as bool,phoneExists: null == phoneExists ? _self.phoneExists : phoneExists // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [EmailPhoneModel].
extension EmailPhoneModelPatterns on EmailPhoneModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EmailPhoneModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EmailPhoneModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EmailPhoneModel value)  $default,){
final _that = this;
switch (_that) {
case _EmailPhoneModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EmailPhoneModel value)?  $default,){
final _that = this;
switch (_that) {
case _EmailPhoneModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'email_exists')  bool emailExists, @JsonKey(name: 'phone_exists')  bool phoneExists)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EmailPhoneModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'email_exists')  bool emailExists, @JsonKey(name: 'phone_exists')  bool phoneExists)  $default,) {final _that = this;
switch (_that) {
case _EmailPhoneModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'email_exists')  bool emailExists, @JsonKey(name: 'phone_exists')  bool phoneExists)?  $default,) {final _that = this;
switch (_that) {
case _EmailPhoneModel() when $default != null:
return $default(_that.emailExists,_that.phoneExists);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EmailPhoneModel implements EmailPhoneModel {
  const _EmailPhoneModel({@JsonKey(name: 'email_exists') required this.emailExists, @JsonKey(name: 'phone_exists') required this.phoneExists});
  factory _EmailPhoneModel.fromJson(Map<String, dynamic> json) => _$EmailPhoneModelFromJson(json);

@override@JsonKey(name: 'email_exists') final  bool emailExists;
@override@JsonKey(name: 'phone_exists') final  bool phoneExists;

/// Create a copy of EmailPhoneModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EmailPhoneModelCopyWith<_EmailPhoneModel> get copyWith => __$EmailPhoneModelCopyWithImpl<_EmailPhoneModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EmailPhoneModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EmailPhoneModel&&(identical(other.emailExists, emailExists) || other.emailExists == emailExists)&&(identical(other.phoneExists, phoneExists) || other.phoneExists == phoneExists));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,emailExists,phoneExists);

@override
String toString() {
  return 'EmailPhoneModel(emailExists: $emailExists, phoneExists: $phoneExists)';
}


}

/// @nodoc
abstract mixin class _$EmailPhoneModelCopyWith<$Res> implements $EmailPhoneModelCopyWith<$Res> {
  factory _$EmailPhoneModelCopyWith(_EmailPhoneModel value, $Res Function(_EmailPhoneModel) _then) = __$EmailPhoneModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'email_exists') bool emailExists,@JsonKey(name: 'phone_exists') bool phoneExists
});




}
/// @nodoc
class __$EmailPhoneModelCopyWithImpl<$Res>
    implements _$EmailPhoneModelCopyWith<$Res> {
  __$EmailPhoneModelCopyWithImpl(this._self, this._then);

  final _EmailPhoneModel _self;
  final $Res Function(_EmailPhoneModel) _then;

/// Create a copy of EmailPhoneModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? emailExists = null,Object? phoneExists = null,}) {
  return _then(_EmailPhoneModel(
emailExists: null == emailExists ? _self.emailExists : emailExists // ignore: cast_nullable_to_non_nullable
as bool,phoneExists: null == phoneExists ? _self.phoneExists : phoneExists // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
