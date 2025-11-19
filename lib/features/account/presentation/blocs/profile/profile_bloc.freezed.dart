// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProfileState {

 bool get isLoading; ProfileEntity? get profileEntity; bool get resultChangePass; bool get resultUpdateUser; Failure? get failure;
/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileStateCopyWith<ProfileState> get copyWith => _$ProfileStateCopyWithImpl<ProfileState>(this as ProfileState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.profileEntity, profileEntity) || other.profileEntity == profileEntity)&&(identical(other.resultChangePass, resultChangePass) || other.resultChangePass == resultChangePass)&&(identical(other.resultUpdateUser, resultUpdateUser) || other.resultUpdateUser == resultUpdateUser)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,profileEntity,resultChangePass,resultUpdateUser,failure);

@override
String toString() {
  return 'ProfileState(isLoading: $isLoading, profileEntity: $profileEntity, resultChangePass: $resultChangePass, resultUpdateUser: $resultUpdateUser, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $ProfileStateCopyWith<$Res>  {
  factory $ProfileStateCopyWith(ProfileState value, $Res Function(ProfileState) _then) = _$ProfileStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, ProfileEntity? profileEntity, bool resultChangePass, bool resultUpdateUser, Failure? failure
});




}
/// @nodoc
class _$ProfileStateCopyWithImpl<$Res>
    implements $ProfileStateCopyWith<$Res> {
  _$ProfileStateCopyWithImpl(this._self, this._then);

  final ProfileState _self;
  final $Res Function(ProfileState) _then;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? profileEntity = freezed,Object? resultChangePass = null,Object? resultUpdateUser = null,Object? failure = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,profileEntity: freezed == profileEntity ? _self.profileEntity : profileEntity // ignore: cast_nullable_to_non_nullable
as ProfileEntity?,resultChangePass: null == resultChangePass ? _self.resultChangePass : resultChangePass // ignore: cast_nullable_to_non_nullable
as bool,resultUpdateUser: null == resultUpdateUser ? _self.resultUpdateUser : resultUpdateUser // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProfileState].
extension ProfileStatePatterns on ProfileState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileState value)  $default,){
final _that = this;
switch (_that) {
case _ProfileState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileState value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  ProfileEntity? profileEntity,  bool resultChangePass,  bool resultUpdateUser,  Failure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileState() when $default != null:
return $default(_that.isLoading,_that.profileEntity,_that.resultChangePass,_that.resultUpdateUser,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  ProfileEntity? profileEntity,  bool resultChangePass,  bool resultUpdateUser,  Failure? failure)  $default,) {final _that = this;
switch (_that) {
case _ProfileState():
return $default(_that.isLoading,_that.profileEntity,_that.resultChangePass,_that.resultUpdateUser,_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  ProfileEntity? profileEntity,  bool resultChangePass,  bool resultUpdateUser,  Failure? failure)?  $default,) {final _that = this;
switch (_that) {
case _ProfileState() when $default != null:
return $default(_that.isLoading,_that.profileEntity,_that.resultChangePass,_that.resultUpdateUser,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _ProfileState implements ProfileState {
  const _ProfileState({this.isLoading = false, this.profileEntity, this.resultChangePass = false, this.resultUpdateUser = false, this.failure});
  

@override@JsonKey() final  bool isLoading;
@override final  ProfileEntity? profileEntity;
@override@JsonKey() final  bool resultChangePass;
@override@JsonKey() final  bool resultUpdateUser;
@override final  Failure? failure;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileStateCopyWith<_ProfileState> get copyWith => __$ProfileStateCopyWithImpl<_ProfileState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.profileEntity, profileEntity) || other.profileEntity == profileEntity)&&(identical(other.resultChangePass, resultChangePass) || other.resultChangePass == resultChangePass)&&(identical(other.resultUpdateUser, resultUpdateUser) || other.resultUpdateUser == resultUpdateUser)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,profileEntity,resultChangePass,resultUpdateUser,failure);

@override
String toString() {
  return 'ProfileState(isLoading: $isLoading, profileEntity: $profileEntity, resultChangePass: $resultChangePass, resultUpdateUser: $resultUpdateUser, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$ProfileStateCopyWith<$Res> implements $ProfileStateCopyWith<$Res> {
  factory _$ProfileStateCopyWith(_ProfileState value, $Res Function(_ProfileState) _then) = __$ProfileStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, ProfileEntity? profileEntity, bool resultChangePass, bool resultUpdateUser, Failure? failure
});




}
/// @nodoc
class __$ProfileStateCopyWithImpl<$Res>
    implements _$ProfileStateCopyWith<$Res> {
  __$ProfileStateCopyWithImpl(this._self, this._then);

  final _ProfileState _self;
  final $Res Function(_ProfileState) _then;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? profileEntity = freezed,Object? resultChangePass = null,Object? resultUpdateUser = null,Object? failure = freezed,}) {
  return _then(_ProfileState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,profileEntity: freezed == profileEntity ? _self.profileEntity : profileEntity // ignore: cast_nullable_to_non_nullable
as ProfileEntity?,resultChangePass: null == resultChangePass ? _self.resultChangePass : resultChangePass // ignore: cast_nullable_to_non_nullable
as bool,resultUpdateUser: null == resultUpdateUser ? _self.resultUpdateUser : resultUpdateUser // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}


}

/// @nodoc
mixin _$ProfileEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileEvent()';
}


}

/// @nodoc
class $ProfileEventCopyWith<$Res>  {
$ProfileEventCopyWith(ProfileEvent _, $Res Function(ProfileEvent) __);
}


/// Adds pattern-matching-related methods to [ProfileEvent].
extension ProfileEventPatterns on ProfileEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( GetDetailUser value)?  getDetailUser,TResult Function( ChangePassword value)?  changePassword,TResult Function( UpdateUser value)?  updateUser,required TResult orElse(),}){
final _that = this;
switch (_that) {
case GetDetailUser() when getDetailUser != null:
return getDetailUser(_that);case ChangePassword() when changePassword != null:
return changePassword(_that);case UpdateUser() when updateUser != null:
return updateUser(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( GetDetailUser value)  getDetailUser,required TResult Function( ChangePassword value)  changePassword,required TResult Function( UpdateUser value)  updateUser,}){
final _that = this;
switch (_that) {
case GetDetailUser():
return getDetailUser(_that);case ChangePassword():
return changePassword(_that);case UpdateUser():
return updateUser(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( GetDetailUser value)?  getDetailUser,TResult? Function( ChangePassword value)?  changePassword,TResult? Function( UpdateUser value)?  updateUser,}){
final _that = this;
switch (_that) {
case GetDetailUser() when getDetailUser != null:
return getDetailUser(_that);case ChangePassword() when changePassword != null:
return changePassword(_that);case UpdateUser() when updateUser != null:
return updateUser(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  getDetailUser,TResult Function( String oldPass,  String newPass,  String newPassCon)?  changePassword,TResult Function( String? fullName,  String? email,  String? phone,  int? bankId,  String? bankAccountNumber,  String? bankAccountName)?  updateUser,required TResult orElse(),}) {final _that = this;
switch (_that) {
case GetDetailUser() when getDetailUser != null:
return getDetailUser();case ChangePassword() when changePassword != null:
return changePassword(_that.oldPass,_that.newPass,_that.newPassCon);case UpdateUser() when updateUser != null:
return updateUser(_that.fullName,_that.email,_that.phone,_that.bankId,_that.bankAccountNumber,_that.bankAccountName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  getDetailUser,required TResult Function( String oldPass,  String newPass,  String newPassCon)  changePassword,required TResult Function( String? fullName,  String? email,  String? phone,  int? bankId,  String? bankAccountNumber,  String? bankAccountName)  updateUser,}) {final _that = this;
switch (_that) {
case GetDetailUser():
return getDetailUser();case ChangePassword():
return changePassword(_that.oldPass,_that.newPass,_that.newPassCon);case UpdateUser():
return updateUser(_that.fullName,_that.email,_that.phone,_that.bankId,_that.bankAccountNumber,_that.bankAccountName);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  getDetailUser,TResult? Function( String oldPass,  String newPass,  String newPassCon)?  changePassword,TResult? Function( String? fullName,  String? email,  String? phone,  int? bankId,  String? bankAccountNumber,  String? bankAccountName)?  updateUser,}) {final _that = this;
switch (_that) {
case GetDetailUser() when getDetailUser != null:
return getDetailUser();case ChangePassword() when changePassword != null:
return changePassword(_that.oldPass,_that.newPass,_that.newPassCon);case UpdateUser() when updateUser != null:
return updateUser(_that.fullName,_that.email,_that.phone,_that.bankId,_that.bankAccountNumber,_that.bankAccountName);case _:
  return null;

}
}

}

/// @nodoc


class GetDetailUser implements ProfileEvent {
  const GetDetailUser();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetDetailUser);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileEvent.getDetailUser()';
}


}




/// @nodoc


class ChangePassword implements ProfileEvent {
  const ChangePassword({required this.oldPass, required this.newPass, required this.newPassCon});
  

 final  String oldPass;
 final  String newPass;
 final  String newPassCon;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChangePasswordCopyWith<ChangePassword> get copyWith => _$ChangePasswordCopyWithImpl<ChangePassword>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChangePassword&&(identical(other.oldPass, oldPass) || other.oldPass == oldPass)&&(identical(other.newPass, newPass) || other.newPass == newPass)&&(identical(other.newPassCon, newPassCon) || other.newPassCon == newPassCon));
}


@override
int get hashCode => Object.hash(runtimeType,oldPass,newPass,newPassCon);

@override
String toString() {
  return 'ProfileEvent.changePassword(oldPass: $oldPass, newPass: $newPass, newPassCon: $newPassCon)';
}


}

/// @nodoc
abstract mixin class $ChangePasswordCopyWith<$Res> implements $ProfileEventCopyWith<$Res> {
  factory $ChangePasswordCopyWith(ChangePassword value, $Res Function(ChangePassword) _then) = _$ChangePasswordCopyWithImpl;
@useResult
$Res call({
 String oldPass, String newPass, String newPassCon
});




}
/// @nodoc
class _$ChangePasswordCopyWithImpl<$Res>
    implements $ChangePasswordCopyWith<$Res> {
  _$ChangePasswordCopyWithImpl(this._self, this._then);

  final ChangePassword _self;
  final $Res Function(ChangePassword) _then;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? oldPass = null,Object? newPass = null,Object? newPassCon = null,}) {
  return _then(ChangePassword(
oldPass: null == oldPass ? _self.oldPass : oldPass // ignore: cast_nullable_to_non_nullable
as String,newPass: null == newPass ? _self.newPass : newPass // ignore: cast_nullable_to_non_nullable
as String,newPassCon: null == newPassCon ? _self.newPassCon : newPassCon // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class UpdateUser implements ProfileEvent {
  const UpdateUser({required this.fullName, required this.email, required this.phone, required this.bankId, required this.bankAccountNumber, required this.bankAccountName});
  

 final  String? fullName;
 final  String? email;
 final  String? phone;
 final  int? bankId;
 final  String? bankAccountNumber;
 final  String? bankAccountName;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateUserCopyWith<UpdateUser> get copyWith => _$UpdateUserCopyWithImpl<UpdateUser>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateUser&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.bankId, bankId) || other.bankId == bankId)&&(identical(other.bankAccountNumber, bankAccountNumber) || other.bankAccountNumber == bankAccountNumber)&&(identical(other.bankAccountName, bankAccountName) || other.bankAccountName == bankAccountName));
}


@override
int get hashCode => Object.hash(runtimeType,fullName,email,phone,bankId,bankAccountNumber,bankAccountName);

@override
String toString() {
  return 'ProfileEvent.updateUser(fullName: $fullName, email: $email, phone: $phone, bankId: $bankId, bankAccountNumber: $bankAccountNumber, bankAccountName: $bankAccountName)';
}


}

/// @nodoc
abstract mixin class $UpdateUserCopyWith<$Res> implements $ProfileEventCopyWith<$Res> {
  factory $UpdateUserCopyWith(UpdateUser value, $Res Function(UpdateUser) _then) = _$UpdateUserCopyWithImpl;
@useResult
$Res call({
 String? fullName, String? email, String? phone, int? bankId, String? bankAccountNumber, String? bankAccountName
});




}
/// @nodoc
class _$UpdateUserCopyWithImpl<$Res>
    implements $UpdateUserCopyWith<$Res> {
  _$UpdateUserCopyWithImpl(this._self, this._then);

  final UpdateUser _self;
  final $Res Function(UpdateUser) _then;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? fullName = freezed,Object? email = freezed,Object? phone = freezed,Object? bankId = freezed,Object? bankAccountNumber = freezed,Object? bankAccountName = freezed,}) {
  return _then(UpdateUser(
fullName: freezed == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,bankId: freezed == bankId ? _self.bankId : bankId // ignore: cast_nullable_to_non_nullable
as int?,bankAccountNumber: freezed == bankAccountNumber ? _self.bankAccountNumber : bankAccountNumber // ignore: cast_nullable_to_non_nullable
as String?,bankAccountName: freezed == bankAccountName ? _self.bankAccountName : bankAccountName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
