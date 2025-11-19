// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'general_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GeneralState {

 bool get isLoading; SettingEntity? get hotline; SettingEntity? get email; SettingEntity? get aboutUs; SettingEntity? get policy; SupportEntity? get support; Failure? get failure;
/// Create a copy of GeneralState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GeneralStateCopyWith<GeneralState> get copyWith => _$GeneralStateCopyWithImpl<GeneralState>(this as GeneralState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GeneralState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.hotline, hotline) || other.hotline == hotline)&&(identical(other.email, email) || other.email == email)&&(identical(other.aboutUs, aboutUs) || other.aboutUs == aboutUs)&&(identical(other.policy, policy) || other.policy == policy)&&(identical(other.support, support) || other.support == support)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,hotline,email,aboutUs,policy,support,failure);

@override
String toString() {
  return 'GeneralState(isLoading: $isLoading, hotline: $hotline, email: $email, aboutUs: $aboutUs, policy: $policy, support: $support, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $GeneralStateCopyWith<$Res>  {
  factory $GeneralStateCopyWith(GeneralState value, $Res Function(GeneralState) _then) = _$GeneralStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, SettingEntity? hotline, SettingEntity? email, SettingEntity? aboutUs, SettingEntity? policy, SupportEntity? support, Failure? failure
});




}
/// @nodoc
class _$GeneralStateCopyWithImpl<$Res>
    implements $GeneralStateCopyWith<$Res> {
  _$GeneralStateCopyWithImpl(this._self, this._then);

  final GeneralState _self;
  final $Res Function(GeneralState) _then;

/// Create a copy of GeneralState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? hotline = freezed,Object? email = freezed,Object? aboutUs = freezed,Object? policy = freezed,Object? support = freezed,Object? failure = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,hotline: freezed == hotline ? _self.hotline : hotline // ignore: cast_nullable_to_non_nullable
as SettingEntity?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as SettingEntity?,aboutUs: freezed == aboutUs ? _self.aboutUs : aboutUs // ignore: cast_nullable_to_non_nullable
as SettingEntity?,policy: freezed == policy ? _self.policy : policy // ignore: cast_nullable_to_non_nullable
as SettingEntity?,support: freezed == support ? _self.support : support // ignore: cast_nullable_to_non_nullable
as SupportEntity?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

}


/// Adds pattern-matching-related methods to [GeneralState].
extension GeneralStatePatterns on GeneralState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GeneralState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GeneralState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GeneralState value)  $default,){
final _that = this;
switch (_that) {
case _GeneralState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GeneralState value)?  $default,){
final _that = this;
switch (_that) {
case _GeneralState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  SettingEntity? hotline,  SettingEntity? email,  SettingEntity? aboutUs,  SettingEntity? policy,  SupportEntity? support,  Failure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GeneralState() when $default != null:
return $default(_that.isLoading,_that.hotline,_that.email,_that.aboutUs,_that.policy,_that.support,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  SettingEntity? hotline,  SettingEntity? email,  SettingEntity? aboutUs,  SettingEntity? policy,  SupportEntity? support,  Failure? failure)  $default,) {final _that = this;
switch (_that) {
case _GeneralState():
return $default(_that.isLoading,_that.hotline,_that.email,_that.aboutUs,_that.policy,_that.support,_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  SettingEntity? hotline,  SettingEntity? email,  SettingEntity? aboutUs,  SettingEntity? policy,  SupportEntity? support,  Failure? failure)?  $default,) {final _that = this;
switch (_that) {
case _GeneralState() when $default != null:
return $default(_that.isLoading,_that.hotline,_that.email,_that.aboutUs,_that.policy,_that.support,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _GeneralState implements GeneralState {
  const _GeneralState({this.isLoading = false, this.hotline, this.email, this.aboutUs, this.policy, this.support, this.failure});
  

@override@JsonKey() final  bool isLoading;
@override final  SettingEntity? hotline;
@override final  SettingEntity? email;
@override final  SettingEntity? aboutUs;
@override final  SettingEntity? policy;
@override final  SupportEntity? support;
@override final  Failure? failure;

/// Create a copy of GeneralState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GeneralStateCopyWith<_GeneralState> get copyWith => __$GeneralStateCopyWithImpl<_GeneralState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GeneralState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.hotline, hotline) || other.hotline == hotline)&&(identical(other.email, email) || other.email == email)&&(identical(other.aboutUs, aboutUs) || other.aboutUs == aboutUs)&&(identical(other.policy, policy) || other.policy == policy)&&(identical(other.support, support) || other.support == support)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,hotline,email,aboutUs,policy,support,failure);

@override
String toString() {
  return 'GeneralState(isLoading: $isLoading, hotline: $hotline, email: $email, aboutUs: $aboutUs, policy: $policy, support: $support, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$GeneralStateCopyWith<$Res> implements $GeneralStateCopyWith<$Res> {
  factory _$GeneralStateCopyWith(_GeneralState value, $Res Function(_GeneralState) _then) = __$GeneralStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, SettingEntity? hotline, SettingEntity? email, SettingEntity? aboutUs, SettingEntity? policy, SupportEntity? support, Failure? failure
});




}
/// @nodoc
class __$GeneralStateCopyWithImpl<$Res>
    implements _$GeneralStateCopyWith<$Res> {
  __$GeneralStateCopyWithImpl(this._self, this._then);

  final _GeneralState _self;
  final $Res Function(_GeneralState) _then;

/// Create a copy of GeneralState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? hotline = freezed,Object? email = freezed,Object? aboutUs = freezed,Object? policy = freezed,Object? support = freezed,Object? failure = freezed,}) {
  return _then(_GeneralState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,hotline: freezed == hotline ? _self.hotline : hotline // ignore: cast_nullable_to_non_nullable
as SettingEntity?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as SettingEntity?,aboutUs: freezed == aboutUs ? _self.aboutUs : aboutUs // ignore: cast_nullable_to_non_nullable
as SettingEntity?,policy: freezed == policy ? _self.policy : policy // ignore: cast_nullable_to_non_nullable
as SettingEntity?,support: freezed == support ? _self.support : support // ignore: cast_nullable_to_non_nullable
as SupportEntity?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}


}

/// @nodoc
mixin _$GeneralEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GeneralEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GeneralEvent()';
}


}

/// @nodoc
class $GeneralEventCopyWith<$Res>  {
$GeneralEventCopyWith(GeneralEvent _, $Res Function(GeneralEvent) __);
}


/// Adds pattern-matching-related methods to [GeneralEvent].
extension GeneralEventPatterns on GeneralEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( GetAboutUs value)?  getAboutUs,TResult Function( GetContact value)?  getContact,TResult Function( GetPolicy value)?  getPolicy,TResult Function( GetSupport value)?  getSupport,required TResult orElse(),}){
final _that = this;
switch (_that) {
case GetAboutUs() when getAboutUs != null:
return getAboutUs(_that);case GetContact() when getContact != null:
return getContact(_that);case GetPolicy() when getPolicy != null:
return getPolicy(_that);case GetSupport() when getSupport != null:
return getSupport(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( GetAboutUs value)  getAboutUs,required TResult Function( GetContact value)  getContact,required TResult Function( GetPolicy value)  getPolicy,required TResult Function( GetSupport value)  getSupport,}){
final _that = this;
switch (_that) {
case GetAboutUs():
return getAboutUs(_that);case GetContact():
return getContact(_that);case GetPolicy():
return getPolicy(_that);case GetSupport():
return getSupport(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( GetAboutUs value)?  getAboutUs,TResult? Function( GetContact value)?  getContact,TResult? Function( GetPolicy value)?  getPolicy,TResult? Function( GetSupport value)?  getSupport,}){
final _that = this;
switch (_that) {
case GetAboutUs() when getAboutUs != null:
return getAboutUs(_that);case GetContact() when getContact != null:
return getContact(_that);case GetPolicy() when getPolicy != null:
return getPolicy(_that);case GetSupport() when getSupport != null:
return getSupport(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  getAboutUs,TResult Function()?  getContact,TResult Function()?  getPolicy,TResult Function( int id)?  getSupport,required TResult orElse(),}) {final _that = this;
switch (_that) {
case GetAboutUs() when getAboutUs != null:
return getAboutUs();case GetContact() when getContact != null:
return getContact();case GetPolicy() when getPolicy != null:
return getPolicy();case GetSupport() when getSupport != null:
return getSupport(_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  getAboutUs,required TResult Function()  getContact,required TResult Function()  getPolicy,required TResult Function( int id)  getSupport,}) {final _that = this;
switch (_that) {
case GetAboutUs():
return getAboutUs();case GetContact():
return getContact();case GetPolicy():
return getPolicy();case GetSupport():
return getSupport(_that.id);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  getAboutUs,TResult? Function()?  getContact,TResult? Function()?  getPolicy,TResult? Function( int id)?  getSupport,}) {final _that = this;
switch (_that) {
case GetAboutUs() when getAboutUs != null:
return getAboutUs();case GetContact() when getContact != null:
return getContact();case GetPolicy() when getPolicy != null:
return getPolicy();case GetSupport() when getSupport != null:
return getSupport(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class GetAboutUs implements GeneralEvent {
  const GetAboutUs();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetAboutUs);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GeneralEvent.getAboutUs()';
}


}




/// @nodoc


class GetContact implements GeneralEvent {
  const GetContact();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetContact);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GeneralEvent.getContact()';
}


}




/// @nodoc


class GetPolicy implements GeneralEvent {
  const GetPolicy();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetPolicy);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GeneralEvent.getPolicy()';
}


}




/// @nodoc


class GetSupport implements GeneralEvent {
  const GetSupport({required this.id});
  

 final  int id;

/// Create a copy of GeneralEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetSupportCopyWith<GetSupport> get copyWith => _$GetSupportCopyWithImpl<GetSupport>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetSupport&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'GeneralEvent.getSupport(id: $id)';
}


}

/// @nodoc
abstract mixin class $GetSupportCopyWith<$Res> implements $GeneralEventCopyWith<$Res> {
  factory $GetSupportCopyWith(GetSupport value, $Res Function(GetSupport) _then) = _$GetSupportCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$GetSupportCopyWithImpl<$Res>
    implements $GetSupportCopyWith<$Res> {
  _$GetSupportCopyWithImpl(this._self, this._then);

  final GetSupport _self;
  final $Res Function(GetSupport) _then;

/// Create a copy of GeneralEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(GetSupport(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
