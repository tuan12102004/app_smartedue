// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'setting_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SettingEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SettingEvent()';
}


}

/// @nodoc
class $SettingEventCopyWith<$Res>  {
$SettingEventCopyWith(SettingEvent _, $Res Function(SettingEvent) __);
}


/// Adds pattern-matching-related methods to [SettingEvent].
extension SettingEventPatterns on SettingEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( GetPolicy value)?  getPolicy,TResult Function( GetAboutUs value)?  getAboutUs,TResult Function( GetContact value)?  getContact,required TResult orElse(),}){
final _that = this;
switch (_that) {
case GetPolicy() when getPolicy != null:
return getPolicy(_that);case GetAboutUs() when getAboutUs != null:
return getAboutUs(_that);case GetContact() when getContact != null:
return getContact(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( GetPolicy value)  getPolicy,required TResult Function( GetAboutUs value)  getAboutUs,required TResult Function( GetContact value)  getContact,}){
final _that = this;
switch (_that) {
case GetPolicy():
return getPolicy(_that);case GetAboutUs():
return getAboutUs(_that);case GetContact():
return getContact(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( GetPolicy value)?  getPolicy,TResult? Function( GetAboutUs value)?  getAboutUs,TResult? Function( GetContact value)?  getContact,}){
final _that = this;
switch (_that) {
case GetPolicy() when getPolicy != null:
return getPolicy(_that);case GetAboutUs() when getAboutUs != null:
return getAboutUs(_that);case GetContact() when getContact != null:
return getContact(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  getPolicy,TResult Function()?  getAboutUs,TResult Function()?  getContact,required TResult orElse(),}) {final _that = this;
switch (_that) {
case GetPolicy() when getPolicy != null:
return getPolicy();case GetAboutUs() when getAboutUs != null:
return getAboutUs();case GetContact() when getContact != null:
return getContact();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  getPolicy,required TResult Function()  getAboutUs,required TResult Function()  getContact,}) {final _that = this;
switch (_that) {
case GetPolicy():
return getPolicy();case GetAboutUs():
return getAboutUs();case GetContact():
return getContact();case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  getPolicy,TResult? Function()?  getAboutUs,TResult? Function()?  getContact,}) {final _that = this;
switch (_that) {
case GetPolicy() when getPolicy != null:
return getPolicy();case GetAboutUs() when getAboutUs != null:
return getAboutUs();case GetContact() when getContact != null:
return getContact();case _:
  return null;

}
}

}

/// @nodoc


class GetPolicy implements SettingEvent {
  const GetPolicy();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetPolicy);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SettingEvent.getPolicy()';
}


}




/// @nodoc


class GetAboutUs implements SettingEvent {
  const GetAboutUs();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetAboutUs);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SettingEvent.getAboutUs()';
}


}




/// @nodoc


class GetContact implements SettingEvent {
  const GetContact();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetContact);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SettingEvent.getContact()';
}


}




/// @nodoc
mixin _$SettingState {

 bool get isLoading; SettingEntity? get policy; SettingEntity? get aboutUs; SettingEntity? get phone; SettingEntity? get email; Failure? get failure;
/// Create a copy of SettingState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettingStateCopyWith<SettingState> get copyWith => _$SettingStateCopyWithImpl<SettingState>(this as SettingState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.policy, policy) || other.policy == policy)&&(identical(other.aboutUs, aboutUs) || other.aboutUs == aboutUs)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,policy,aboutUs,phone,email,failure);

@override
String toString() {
  return 'SettingState(isLoading: $isLoading, policy: $policy, aboutUs: $aboutUs, phone: $phone, email: $email, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $SettingStateCopyWith<$Res>  {
  factory $SettingStateCopyWith(SettingState value, $Res Function(SettingState) _then) = _$SettingStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, SettingEntity? policy, SettingEntity? aboutUs, SettingEntity? phone, SettingEntity? email, Failure? failure
});




}
/// @nodoc
class _$SettingStateCopyWithImpl<$Res>
    implements $SettingStateCopyWith<$Res> {
  _$SettingStateCopyWithImpl(this._self, this._then);

  final SettingState _self;
  final $Res Function(SettingState) _then;

/// Create a copy of SettingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? policy = freezed,Object? aboutUs = freezed,Object? phone = freezed,Object? email = freezed,Object? failure = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,policy: freezed == policy ? _self.policy : policy // ignore: cast_nullable_to_non_nullable
as SettingEntity?,aboutUs: freezed == aboutUs ? _self.aboutUs : aboutUs // ignore: cast_nullable_to_non_nullable
as SettingEntity?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as SettingEntity?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as SettingEntity?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

}


/// Adds pattern-matching-related methods to [SettingState].
extension SettingStatePatterns on SettingState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SettingState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SettingState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SettingState value)  $default,){
final _that = this;
switch (_that) {
case _SettingState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SettingState value)?  $default,){
final _that = this;
switch (_that) {
case _SettingState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  SettingEntity? policy,  SettingEntity? aboutUs,  SettingEntity? phone,  SettingEntity? email,  Failure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SettingState() when $default != null:
return $default(_that.isLoading,_that.policy,_that.aboutUs,_that.phone,_that.email,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  SettingEntity? policy,  SettingEntity? aboutUs,  SettingEntity? phone,  SettingEntity? email,  Failure? failure)  $default,) {final _that = this;
switch (_that) {
case _SettingState():
return $default(_that.isLoading,_that.policy,_that.aboutUs,_that.phone,_that.email,_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  SettingEntity? policy,  SettingEntity? aboutUs,  SettingEntity? phone,  SettingEntity? email,  Failure? failure)?  $default,) {final _that = this;
switch (_that) {
case _SettingState() when $default != null:
return $default(_that.isLoading,_that.policy,_that.aboutUs,_that.phone,_that.email,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _SettingState implements SettingState {
  const _SettingState({this.isLoading = false, this.policy, this.aboutUs, this.phone, this.email, this.failure});
  

@override@JsonKey() final  bool isLoading;
@override final  SettingEntity? policy;
@override final  SettingEntity? aboutUs;
@override final  SettingEntity? phone;
@override final  SettingEntity? email;
@override final  Failure? failure;

/// Create a copy of SettingState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SettingStateCopyWith<_SettingState> get copyWith => __$SettingStateCopyWithImpl<_SettingState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SettingState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.policy, policy) || other.policy == policy)&&(identical(other.aboutUs, aboutUs) || other.aboutUs == aboutUs)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,policy,aboutUs,phone,email,failure);

@override
String toString() {
  return 'SettingState(isLoading: $isLoading, policy: $policy, aboutUs: $aboutUs, phone: $phone, email: $email, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$SettingStateCopyWith<$Res> implements $SettingStateCopyWith<$Res> {
  factory _$SettingStateCopyWith(_SettingState value, $Res Function(_SettingState) _then) = __$SettingStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, SettingEntity? policy, SettingEntity? aboutUs, SettingEntity? phone, SettingEntity? email, Failure? failure
});




}
/// @nodoc
class __$SettingStateCopyWithImpl<$Res>
    implements _$SettingStateCopyWith<$Res> {
  __$SettingStateCopyWithImpl(this._self, this._then);

  final _SettingState _self;
  final $Res Function(_SettingState) _then;

/// Create a copy of SettingState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? policy = freezed,Object? aboutUs = freezed,Object? phone = freezed,Object? email = freezed,Object? failure = freezed,}) {
  return _then(_SettingState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,policy: freezed == policy ? _self.policy : policy // ignore: cast_nullable_to_non_nullable
as SettingEntity?,aboutUs: freezed == aboutUs ? _self.aboutUs : aboutUs // ignore: cast_nullable_to_non_nullable
as SettingEntity?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as SettingEntity?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as SettingEntity?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}


}

// dart format on
