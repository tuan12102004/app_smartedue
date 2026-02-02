// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthState implements DiagnosticableTreeMixin {

 bool get isLoading; bool get emailExist; bool get phoneExist; bool get updateTokenSuccess; bool get unActiveAccount; String? get accessToken; String? get resultSignUp; String? get resultForgotPass; Failure? get failure;
/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthStateCopyWith<AuthState> get copyWith => _$AuthStateCopyWithImpl<AuthState>(this as AuthState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'AuthState'))
    ..add(DiagnosticsProperty('isLoading', isLoading))..add(DiagnosticsProperty('emailExist', emailExist))..add(DiagnosticsProperty('phoneExist', phoneExist))..add(DiagnosticsProperty('updateTokenSuccess', updateTokenSuccess))..add(DiagnosticsProperty('unActiveAccount', unActiveAccount))..add(DiagnosticsProperty('accessToken', accessToken))..add(DiagnosticsProperty('resultSignUp', resultSignUp))..add(DiagnosticsProperty('resultForgotPass', resultForgotPass))..add(DiagnosticsProperty('failure', failure));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.emailExist, emailExist) || other.emailExist == emailExist)&&(identical(other.phoneExist, phoneExist) || other.phoneExist == phoneExist)&&(identical(other.updateTokenSuccess, updateTokenSuccess) || other.updateTokenSuccess == updateTokenSuccess)&&(identical(other.unActiveAccount, unActiveAccount) || other.unActiveAccount == unActiveAccount)&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken)&&(identical(other.resultSignUp, resultSignUp) || other.resultSignUp == resultSignUp)&&(identical(other.resultForgotPass, resultForgotPass) || other.resultForgotPass == resultForgotPass)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,emailExist,phoneExist,updateTokenSuccess,unActiveAccount,accessToken,resultSignUp,resultForgotPass,failure);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'AuthState(isLoading: $isLoading, emailExist: $emailExist, phoneExist: $phoneExist, updateTokenSuccess: $updateTokenSuccess, unActiveAccount: $unActiveAccount, accessToken: $accessToken, resultSignUp: $resultSignUp, resultForgotPass: $resultForgotPass, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $AuthStateCopyWith<$Res>  {
  factory $AuthStateCopyWith(AuthState value, $Res Function(AuthState) _then) = _$AuthStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, bool emailExist, bool phoneExist, bool updateTokenSuccess, bool unActiveAccount, String? accessToken, String? resultSignUp, String? resultForgotPass, Failure? failure
});




}
/// @nodoc
class _$AuthStateCopyWithImpl<$Res>
    implements $AuthStateCopyWith<$Res> {
  _$AuthStateCopyWithImpl(this._self, this._then);

  final AuthState _self;
  final $Res Function(AuthState) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? emailExist = null,Object? phoneExist = null,Object? updateTokenSuccess = null,Object? unActiveAccount = null,Object? accessToken = freezed,Object? resultSignUp = freezed,Object? resultForgotPass = freezed,Object? failure = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,emailExist: null == emailExist ? _self.emailExist : emailExist // ignore: cast_nullable_to_non_nullable
as bool,phoneExist: null == phoneExist ? _self.phoneExist : phoneExist // ignore: cast_nullable_to_non_nullable
as bool,updateTokenSuccess: null == updateTokenSuccess ? _self.updateTokenSuccess : updateTokenSuccess // ignore: cast_nullable_to_non_nullable
as bool,unActiveAccount: null == unActiveAccount ? _self.unActiveAccount : unActiveAccount // ignore: cast_nullable_to_non_nullable
as bool,accessToken: freezed == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String?,resultSignUp: freezed == resultSignUp ? _self.resultSignUp : resultSignUp // ignore: cast_nullable_to_non_nullable
as String?,resultForgotPass: freezed == resultForgotPass ? _self.resultForgotPass : resultForgotPass // ignore: cast_nullable_to_non_nullable
as String?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthState].
extension AuthStatePatterns on AuthState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthState value)  $default,){
final _that = this;
switch (_that) {
case _AuthState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthState value)?  $default,){
final _that = this;
switch (_that) {
case _AuthState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  bool emailExist,  bool phoneExist,  bool updateTokenSuccess,  bool unActiveAccount,  String? accessToken,  String? resultSignUp,  String? resultForgotPass,  Failure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthState() when $default != null:
return $default(_that.isLoading,_that.emailExist,_that.phoneExist,_that.updateTokenSuccess,_that.unActiveAccount,_that.accessToken,_that.resultSignUp,_that.resultForgotPass,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  bool emailExist,  bool phoneExist,  bool updateTokenSuccess,  bool unActiveAccount,  String? accessToken,  String? resultSignUp,  String? resultForgotPass,  Failure? failure)  $default,) {final _that = this;
switch (_that) {
case _AuthState():
return $default(_that.isLoading,_that.emailExist,_that.phoneExist,_that.updateTokenSuccess,_that.unActiveAccount,_that.accessToken,_that.resultSignUp,_that.resultForgotPass,_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  bool emailExist,  bool phoneExist,  bool updateTokenSuccess,  bool unActiveAccount,  String? accessToken,  String? resultSignUp,  String? resultForgotPass,  Failure? failure)?  $default,) {final _that = this;
switch (_that) {
case _AuthState() when $default != null:
return $default(_that.isLoading,_that.emailExist,_that.phoneExist,_that.updateTokenSuccess,_that.unActiveAccount,_that.accessToken,_that.resultSignUp,_that.resultForgotPass,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _AuthState with DiagnosticableTreeMixin implements AuthState {
  const _AuthState({this.isLoading = false, this.emailExist = false, this.phoneExist = false, this.updateTokenSuccess = false, this.unActiveAccount = false, this.accessToken, this.resultSignUp, this.resultForgotPass, this.failure});
  

@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool emailExist;
@override@JsonKey() final  bool phoneExist;
@override@JsonKey() final  bool updateTokenSuccess;
@override@JsonKey() final  bool unActiveAccount;
@override final  String? accessToken;
@override final  String? resultSignUp;
@override final  String? resultForgotPass;
@override final  Failure? failure;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthStateCopyWith<_AuthState> get copyWith => __$AuthStateCopyWithImpl<_AuthState>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'AuthState'))
    ..add(DiagnosticsProperty('isLoading', isLoading))..add(DiagnosticsProperty('emailExist', emailExist))..add(DiagnosticsProperty('phoneExist', phoneExist))..add(DiagnosticsProperty('updateTokenSuccess', updateTokenSuccess))..add(DiagnosticsProperty('unActiveAccount', unActiveAccount))..add(DiagnosticsProperty('accessToken', accessToken))..add(DiagnosticsProperty('resultSignUp', resultSignUp))..add(DiagnosticsProperty('resultForgotPass', resultForgotPass))..add(DiagnosticsProperty('failure', failure));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.emailExist, emailExist) || other.emailExist == emailExist)&&(identical(other.phoneExist, phoneExist) || other.phoneExist == phoneExist)&&(identical(other.updateTokenSuccess, updateTokenSuccess) || other.updateTokenSuccess == updateTokenSuccess)&&(identical(other.unActiveAccount, unActiveAccount) || other.unActiveAccount == unActiveAccount)&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken)&&(identical(other.resultSignUp, resultSignUp) || other.resultSignUp == resultSignUp)&&(identical(other.resultForgotPass, resultForgotPass) || other.resultForgotPass == resultForgotPass)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,emailExist,phoneExist,updateTokenSuccess,unActiveAccount,accessToken,resultSignUp,resultForgotPass,failure);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'AuthState(isLoading: $isLoading, emailExist: $emailExist, phoneExist: $phoneExist, updateTokenSuccess: $updateTokenSuccess, unActiveAccount: $unActiveAccount, accessToken: $accessToken, resultSignUp: $resultSignUp, resultForgotPass: $resultForgotPass, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$AuthStateCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$AuthStateCopyWith(_AuthState value, $Res Function(_AuthState) _then) = __$AuthStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, bool emailExist, bool phoneExist, bool updateTokenSuccess, bool unActiveAccount, String? accessToken, String? resultSignUp, String? resultForgotPass, Failure? failure
});




}
/// @nodoc
class __$AuthStateCopyWithImpl<$Res>
    implements _$AuthStateCopyWith<$Res> {
  __$AuthStateCopyWithImpl(this._self, this._then);

  final _AuthState _self;
  final $Res Function(_AuthState) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? emailExist = null,Object? phoneExist = null,Object? updateTokenSuccess = null,Object? unActiveAccount = null,Object? accessToken = freezed,Object? resultSignUp = freezed,Object? resultForgotPass = freezed,Object? failure = freezed,}) {
  return _then(_AuthState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,emailExist: null == emailExist ? _self.emailExist : emailExist // ignore: cast_nullable_to_non_nullable
as bool,phoneExist: null == phoneExist ? _self.phoneExist : phoneExist // ignore: cast_nullable_to_non_nullable
as bool,updateTokenSuccess: null == updateTokenSuccess ? _self.updateTokenSuccess : updateTokenSuccess // ignore: cast_nullable_to_non_nullable
as bool,unActiveAccount: null == unActiveAccount ? _self.unActiveAccount : unActiveAccount // ignore: cast_nullable_to_non_nullable
as bool,accessToken: freezed == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String?,resultSignUp: freezed == resultSignUp ? _self.resultSignUp : resultSignUp // ignore: cast_nullable_to_non_nullable
as String?,resultForgotPass: freezed == resultForgotPass ? _self.resultForgotPass : resultForgotPass // ignore: cast_nullable_to_non_nullable
as String?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}


}

/// @nodoc
mixin _$AuthEvent implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'AuthEvent'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'AuthEvent()';
}


}

/// @nodoc
class $AuthEventCopyWith<$Res>  {
$AuthEventCopyWith(AuthEvent _, $Res Function(AuthEvent) __);
}


/// Adds pattern-matching-related methods to [AuthEvent].
extension AuthEventPatterns on AuthEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Login value)?  login,TResult Function( CheckEmailPhoneExist value)?  checkEmailPhoneExist,TResult Function( SignUp value)?  signUp,TResult Function( ForgotPass value)?  forgotPass,TResult Function( UpdateDeviceToken value)?  updateDeviceToken,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Login() when login != null:
return login(_that);case CheckEmailPhoneExist() when checkEmailPhoneExist != null:
return checkEmailPhoneExist(_that);case SignUp() when signUp != null:
return signUp(_that);case ForgotPass() when forgotPass != null:
return forgotPass(_that);case UpdateDeviceToken() when updateDeviceToken != null:
return updateDeviceToken(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Login value)  login,required TResult Function( CheckEmailPhoneExist value)  checkEmailPhoneExist,required TResult Function( SignUp value)  signUp,required TResult Function( ForgotPass value)  forgotPass,required TResult Function( UpdateDeviceToken value)  updateDeviceToken,}){
final _that = this;
switch (_that) {
case Login():
return login(_that);case CheckEmailPhoneExist():
return checkEmailPhoneExist(_that);case SignUp():
return signUp(_that);case ForgotPass():
return forgotPass(_that);case UpdateDeviceToken():
return updateDeviceToken(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Login value)?  login,TResult? Function( CheckEmailPhoneExist value)?  checkEmailPhoneExist,TResult? Function( SignUp value)?  signUp,TResult? Function( ForgotPass value)?  forgotPass,TResult? Function( UpdateDeviceToken value)?  updateDeviceToken,}){
final _that = this;
switch (_that) {
case Login() when login != null:
return login(_that);case CheckEmailPhoneExist() when checkEmailPhoneExist != null:
return checkEmailPhoneExist(_that);case SignUp() when signUp != null:
return signUp(_that);case ForgotPass() when forgotPass != null:
return forgotPass(_that);case UpdateDeviceToken() when updateDeviceToken != null:
return updateDeviceToken(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String phone,  String password)?  login,TResult Function( String phone,  String email)?  checkEmailPhoneExist,TResult Function( String email,  String password,  String passwordConfirm,  String fullname,  String phone,  String birthday,  int gender)?  signUp,TResult Function( String email,  String password,  String passwordConfirm)?  forgotPass,TResult Function()?  updateDeviceToken,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Login() when login != null:
return login(_that.phone,_that.password);case CheckEmailPhoneExist() when checkEmailPhoneExist != null:
return checkEmailPhoneExist(_that.phone,_that.email);case SignUp() when signUp != null:
return signUp(_that.email,_that.password,_that.passwordConfirm,_that.fullname,_that.phone,_that.birthday,_that.gender);case ForgotPass() when forgotPass != null:
return forgotPass(_that.email,_that.password,_that.passwordConfirm);case UpdateDeviceToken() when updateDeviceToken != null:
return updateDeviceToken();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String phone,  String password)  login,required TResult Function( String phone,  String email)  checkEmailPhoneExist,required TResult Function( String email,  String password,  String passwordConfirm,  String fullname,  String phone,  String birthday,  int gender)  signUp,required TResult Function( String email,  String password,  String passwordConfirm)  forgotPass,required TResult Function()  updateDeviceToken,}) {final _that = this;
switch (_that) {
case Login():
return login(_that.phone,_that.password);case CheckEmailPhoneExist():
return checkEmailPhoneExist(_that.phone,_that.email);case SignUp():
return signUp(_that.email,_that.password,_that.passwordConfirm,_that.fullname,_that.phone,_that.birthday,_that.gender);case ForgotPass():
return forgotPass(_that.email,_that.password,_that.passwordConfirm);case UpdateDeviceToken():
return updateDeviceToken();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String phone,  String password)?  login,TResult? Function( String phone,  String email)?  checkEmailPhoneExist,TResult? Function( String email,  String password,  String passwordConfirm,  String fullname,  String phone,  String birthday,  int gender)?  signUp,TResult? Function( String email,  String password,  String passwordConfirm)?  forgotPass,TResult? Function()?  updateDeviceToken,}) {final _that = this;
switch (_that) {
case Login() when login != null:
return login(_that.phone,_that.password);case CheckEmailPhoneExist() when checkEmailPhoneExist != null:
return checkEmailPhoneExist(_that.phone,_that.email);case SignUp() when signUp != null:
return signUp(_that.email,_that.password,_that.passwordConfirm,_that.fullname,_that.phone,_that.birthday,_that.gender);case ForgotPass() when forgotPass != null:
return forgotPass(_that.email,_that.password,_that.passwordConfirm);case UpdateDeviceToken() when updateDeviceToken != null:
return updateDeviceToken();case _:
  return null;

}
}

}

/// @nodoc


class Login with DiagnosticableTreeMixin implements AuthEvent {
  const Login({required this.phone, required this.password});
  

 final  String phone;
 final  String password;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginCopyWith<Login> get copyWith => _$LoginCopyWithImpl<Login>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'AuthEvent.login'))
    ..add(DiagnosticsProperty('phone', phone))..add(DiagnosticsProperty('password', password));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Login&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.password, password) || other.password == password));
}


@override
int get hashCode => Object.hash(runtimeType,phone,password);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'AuthEvent.login(phone: $phone, password: $password)';
}


}

/// @nodoc
abstract mixin class $LoginCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory $LoginCopyWith(Login value, $Res Function(Login) _then) = _$LoginCopyWithImpl;
@useResult
$Res call({
 String phone, String password
});




}
/// @nodoc
class _$LoginCopyWithImpl<$Res>
    implements $LoginCopyWith<$Res> {
  _$LoginCopyWithImpl(this._self, this._then);

  final Login _self;
  final $Res Function(Login) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? phone = null,Object? password = null,}) {
  return _then(Login(
phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class CheckEmailPhoneExist with DiagnosticableTreeMixin implements AuthEvent {
  const CheckEmailPhoneExist({required this.phone, required this.email});
  

 final  String phone;
 final  String email;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckEmailPhoneExistCopyWith<CheckEmailPhoneExist> get copyWith => _$CheckEmailPhoneExistCopyWithImpl<CheckEmailPhoneExist>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'AuthEvent.checkEmailPhoneExist'))
    ..add(DiagnosticsProperty('phone', phone))..add(DiagnosticsProperty('email', email));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckEmailPhoneExist&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email));
}


@override
int get hashCode => Object.hash(runtimeType,phone,email);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'AuthEvent.checkEmailPhoneExist(phone: $phone, email: $email)';
}


}

/// @nodoc
abstract mixin class $CheckEmailPhoneExistCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory $CheckEmailPhoneExistCopyWith(CheckEmailPhoneExist value, $Res Function(CheckEmailPhoneExist) _then) = _$CheckEmailPhoneExistCopyWithImpl;
@useResult
$Res call({
 String phone, String email
});




}
/// @nodoc
class _$CheckEmailPhoneExistCopyWithImpl<$Res>
    implements $CheckEmailPhoneExistCopyWith<$Res> {
  _$CheckEmailPhoneExistCopyWithImpl(this._self, this._then);

  final CheckEmailPhoneExist _self;
  final $Res Function(CheckEmailPhoneExist) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? phone = null,Object? email = null,}) {
  return _then(CheckEmailPhoneExist(
phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SignUp with DiagnosticableTreeMixin implements AuthEvent {
  const SignUp({required this.email, required this.password, required this.passwordConfirm, required this.fullname, required this.phone, required this.birthday, required this.gender});
  

 final  String email;
 final  String password;
 final  String passwordConfirm;
 final  String fullname;
 final  String phone;
 final  String birthday;
 final  int gender;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignUpCopyWith<SignUp> get copyWith => _$SignUpCopyWithImpl<SignUp>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'AuthEvent.signUp'))
    ..add(DiagnosticsProperty('email', email))..add(DiagnosticsProperty('password', password))..add(DiagnosticsProperty('passwordConfirm', passwordConfirm))..add(DiagnosticsProperty('fullname', fullname))..add(DiagnosticsProperty('phone', phone))..add(DiagnosticsProperty('birthday', birthday))..add(DiagnosticsProperty('gender', gender));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SignUp&&(identical(other.email, email) || other.email == email)&&(identical(other.password, password) || other.password == password)&&(identical(other.passwordConfirm, passwordConfirm) || other.passwordConfirm == passwordConfirm)&&(identical(other.fullname, fullname) || other.fullname == fullname)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.birthday, birthday) || other.birthday == birthday)&&(identical(other.gender, gender) || other.gender == gender));
}


@override
int get hashCode => Object.hash(runtimeType,email,password,passwordConfirm,fullname,phone,birthday,gender);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'AuthEvent.signUp(email: $email, password: $password, passwordConfirm: $passwordConfirm, fullname: $fullname, phone: $phone, birthday: $birthday, gender: $gender)';
}


}

/// @nodoc
abstract mixin class $SignUpCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory $SignUpCopyWith(SignUp value, $Res Function(SignUp) _then) = _$SignUpCopyWithImpl;
@useResult
$Res call({
 String email, String password, String passwordConfirm, String fullname, String phone, String birthday, int gender
});




}
/// @nodoc
class _$SignUpCopyWithImpl<$Res>
    implements $SignUpCopyWith<$Res> {
  _$SignUpCopyWithImpl(this._self, this._then);

  final SignUp _self;
  final $Res Function(SignUp) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = null,Object? password = null,Object? passwordConfirm = null,Object? fullname = null,Object? phone = null,Object? birthday = null,Object? gender = null,}) {
  return _then(SignUp(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,passwordConfirm: null == passwordConfirm ? _self.passwordConfirm : passwordConfirm // ignore: cast_nullable_to_non_nullable
as String,fullname: null == fullname ? _self.fullname : fullname // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,birthday: null == birthday ? _self.birthday : birthday // ignore: cast_nullable_to_non_nullable
as String,gender: null == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class ForgotPass with DiagnosticableTreeMixin implements AuthEvent {
  const ForgotPass({required this.email, required this.password, required this.passwordConfirm});
  

 final  String email;
 final  String password;
 final  String passwordConfirm;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ForgotPassCopyWith<ForgotPass> get copyWith => _$ForgotPassCopyWithImpl<ForgotPass>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'AuthEvent.forgotPass'))
    ..add(DiagnosticsProperty('email', email))..add(DiagnosticsProperty('password', password))..add(DiagnosticsProperty('passwordConfirm', passwordConfirm));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ForgotPass&&(identical(other.email, email) || other.email == email)&&(identical(other.password, password) || other.password == password)&&(identical(other.passwordConfirm, passwordConfirm) || other.passwordConfirm == passwordConfirm));
}


@override
int get hashCode => Object.hash(runtimeType,email,password,passwordConfirm);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'AuthEvent.forgotPass(email: $email, password: $password, passwordConfirm: $passwordConfirm)';
}


}

/// @nodoc
abstract mixin class $ForgotPassCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory $ForgotPassCopyWith(ForgotPass value, $Res Function(ForgotPass) _then) = _$ForgotPassCopyWithImpl;
@useResult
$Res call({
 String email, String password, String passwordConfirm
});




}
/// @nodoc
class _$ForgotPassCopyWithImpl<$Res>
    implements $ForgotPassCopyWith<$Res> {
  _$ForgotPassCopyWithImpl(this._self, this._then);

  final ForgotPass _self;
  final $Res Function(ForgotPass) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = null,Object? password = null,Object? passwordConfirm = null,}) {
  return _then(ForgotPass(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,passwordConfirm: null == passwordConfirm ? _self.passwordConfirm : passwordConfirm // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class UpdateDeviceToken with DiagnosticableTreeMixin implements AuthEvent {
  const UpdateDeviceToken();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'AuthEvent.updateDeviceToken'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateDeviceToken);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'AuthEvent.updateDeviceToken()';
}


}




// dart format on
