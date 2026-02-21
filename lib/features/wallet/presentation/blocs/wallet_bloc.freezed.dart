// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wallet_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WalletEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WalletEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'WalletEvent()';
}


}

/// @nodoc
class $WalletEventCopyWith<$Res>  {
$WalletEventCopyWith(WalletEvent _, $Res Function(WalletEvent) __);
}


/// Adds pattern-matching-related methods to [WalletEvent].
extension WalletEventPatterns on WalletEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( GetBalance value)?  getBalance,TResult Function( CheckBalance value)?  checkBalance,TResult Function( WithdrawBalance value)?  withdrawBalance,required TResult orElse(),}){
final _that = this;
switch (_that) {
case GetBalance() when getBalance != null:
return getBalance(_that);case CheckBalance() when checkBalance != null:
return checkBalance(_that);case WithdrawBalance() when withdrawBalance != null:
return withdrawBalance(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( GetBalance value)  getBalance,required TResult Function( CheckBalance value)  checkBalance,required TResult Function( WithdrawBalance value)  withdrawBalance,}){
final _that = this;
switch (_that) {
case GetBalance():
return getBalance(_that);case CheckBalance():
return checkBalance(_that);case WithdrawBalance():
return withdrawBalance(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( GetBalance value)?  getBalance,TResult? Function( CheckBalance value)?  checkBalance,TResult? Function( WithdrawBalance value)?  withdrawBalance,}){
final _that = this;
switch (_that) {
case GetBalance() when getBalance != null:
return getBalance(_that);case CheckBalance() when checkBalance != null:
return checkBalance(_that);case WithdrawBalance() when withdrawBalance != null:
return withdrawBalance(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  getBalance,TResult Function( double total,  String type)?  checkBalance,TResult Function( String bankAccountNumber,  double bankId,  double amount)?  withdrawBalance,required TResult orElse(),}) {final _that = this;
switch (_that) {
case GetBalance() when getBalance != null:
return getBalance();case CheckBalance() when checkBalance != null:
return checkBalance(_that.total,_that.type);case WithdrawBalance() when withdrawBalance != null:
return withdrawBalance(_that.bankAccountNumber,_that.bankId,_that.amount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  getBalance,required TResult Function( double total,  String type)  checkBalance,required TResult Function( String bankAccountNumber,  double bankId,  double amount)  withdrawBalance,}) {final _that = this;
switch (_that) {
case GetBalance():
return getBalance();case CheckBalance():
return checkBalance(_that.total,_that.type);case WithdrawBalance():
return withdrawBalance(_that.bankAccountNumber,_that.bankId,_that.amount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  getBalance,TResult? Function( double total,  String type)?  checkBalance,TResult? Function( String bankAccountNumber,  double bankId,  double amount)?  withdrawBalance,}) {final _that = this;
switch (_that) {
case GetBalance() when getBalance != null:
return getBalance();case CheckBalance() when checkBalance != null:
return checkBalance(_that.total,_that.type);case WithdrawBalance() when withdrawBalance != null:
return withdrawBalance(_that.bankAccountNumber,_that.bankId,_that.amount);case _:
  return null;

}
}

}

/// @nodoc


class GetBalance implements WalletEvent {
  const GetBalance();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetBalance);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'WalletEvent.getBalance()';
}


}




/// @nodoc


class CheckBalance implements WalletEvent {
  const CheckBalance({required this.total, required this.type});
  

 final  double total;
 final  String type;

/// Create a copy of WalletEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckBalanceCopyWith<CheckBalance> get copyWith => _$CheckBalanceCopyWithImpl<CheckBalance>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckBalance&&(identical(other.total, total) || other.total == total)&&(identical(other.type, type) || other.type == type));
}


@override
int get hashCode => Object.hash(runtimeType,total,type);

@override
String toString() {
  return 'WalletEvent.checkBalance(total: $total, type: $type)';
}


}

/// @nodoc
abstract mixin class $CheckBalanceCopyWith<$Res> implements $WalletEventCopyWith<$Res> {
  factory $CheckBalanceCopyWith(CheckBalance value, $Res Function(CheckBalance) _then) = _$CheckBalanceCopyWithImpl;
@useResult
$Res call({
 double total, String type
});




}
/// @nodoc
class _$CheckBalanceCopyWithImpl<$Res>
    implements $CheckBalanceCopyWith<$Res> {
  _$CheckBalanceCopyWithImpl(this._self, this._then);

  final CheckBalance _self;
  final $Res Function(CheckBalance) _then;

/// Create a copy of WalletEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? total = null,Object? type = null,}) {
  return _then(CheckBalance(
total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class WithdrawBalance implements WalletEvent {
  const WithdrawBalance({required this.bankAccountNumber, required this.bankId, required this.amount});
  

 final  String bankAccountNumber;
 final  double bankId;
 final  double amount;

/// Create a copy of WalletEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WithdrawBalanceCopyWith<WithdrawBalance> get copyWith => _$WithdrawBalanceCopyWithImpl<WithdrawBalance>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WithdrawBalance&&(identical(other.bankAccountNumber, bankAccountNumber) || other.bankAccountNumber == bankAccountNumber)&&(identical(other.bankId, bankId) || other.bankId == bankId)&&(identical(other.amount, amount) || other.amount == amount));
}


@override
int get hashCode => Object.hash(runtimeType,bankAccountNumber,bankId,amount);

@override
String toString() {
  return 'WalletEvent.withdrawBalance(bankAccountNumber: $bankAccountNumber, bankId: $bankId, amount: $amount)';
}


}

/// @nodoc
abstract mixin class $WithdrawBalanceCopyWith<$Res> implements $WalletEventCopyWith<$Res> {
  factory $WithdrawBalanceCopyWith(WithdrawBalance value, $Res Function(WithdrawBalance) _then) = _$WithdrawBalanceCopyWithImpl;
@useResult
$Res call({
 String bankAccountNumber, double bankId, double amount
});




}
/// @nodoc
class _$WithdrawBalanceCopyWithImpl<$Res>
    implements $WithdrawBalanceCopyWith<$Res> {
  _$WithdrawBalanceCopyWithImpl(this._self, this._then);

  final WithdrawBalance _self;
  final $Res Function(WithdrawBalance) _then;

/// Create a copy of WalletEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? bankAccountNumber = null,Object? bankId = null,Object? amount = null,}) {
  return _then(WithdrawBalance(
bankAccountNumber: null == bankAccountNumber ? _self.bankAccountNumber : bankAccountNumber // ignore: cast_nullable_to_non_nullable
as String,bankId: null == bankId ? _self.bankId : bankId // ignore: cast_nullable_to_non_nullable
as double,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$WalletState {

 bool get isLoading; bool get success; WalletEntity? get wallet; Failure? get failure;
/// Create a copy of WalletState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WalletStateCopyWith<WalletState> get copyWith => _$WalletStateCopyWithImpl<WalletState>(this as WalletState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WalletState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.success, success) || other.success == success)&&(identical(other.wallet, wallet) || other.wallet == wallet)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,success,wallet,failure);

@override
String toString() {
  return 'WalletState(isLoading: $isLoading, success: $success, wallet: $wallet, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $WalletStateCopyWith<$Res>  {
  factory $WalletStateCopyWith(WalletState value, $Res Function(WalletState) _then) = _$WalletStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, bool success, WalletEntity? wallet, Failure? failure
});




}
/// @nodoc
class _$WalletStateCopyWithImpl<$Res>
    implements $WalletStateCopyWith<$Res> {
  _$WalletStateCopyWithImpl(this._self, this._then);

  final WalletState _self;
  final $Res Function(WalletState) _then;

/// Create a copy of WalletState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? success = null,Object? wallet = freezed,Object? failure = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,wallet: freezed == wallet ? _self.wallet : wallet // ignore: cast_nullable_to_non_nullable
as WalletEntity?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

}


/// Adds pattern-matching-related methods to [WalletState].
extension WalletStatePatterns on WalletState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WalletState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WalletState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WalletState value)  $default,){
final _that = this;
switch (_that) {
case _WalletState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WalletState value)?  $default,){
final _that = this;
switch (_that) {
case _WalletState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  bool success,  WalletEntity? wallet,  Failure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WalletState() when $default != null:
return $default(_that.isLoading,_that.success,_that.wallet,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  bool success,  WalletEntity? wallet,  Failure? failure)  $default,) {final _that = this;
switch (_that) {
case _WalletState():
return $default(_that.isLoading,_that.success,_that.wallet,_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  bool success,  WalletEntity? wallet,  Failure? failure)?  $default,) {final _that = this;
switch (_that) {
case _WalletState() when $default != null:
return $default(_that.isLoading,_that.success,_that.wallet,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _WalletState implements WalletState {
  const _WalletState({this.isLoading = false, this.success = false, this.wallet, this.failure});
  

@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool success;
@override final  WalletEntity? wallet;
@override final  Failure? failure;

/// Create a copy of WalletState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WalletStateCopyWith<_WalletState> get copyWith => __$WalletStateCopyWithImpl<_WalletState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WalletState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.success, success) || other.success == success)&&(identical(other.wallet, wallet) || other.wallet == wallet)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,success,wallet,failure);

@override
String toString() {
  return 'WalletState(isLoading: $isLoading, success: $success, wallet: $wallet, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$WalletStateCopyWith<$Res> implements $WalletStateCopyWith<$Res> {
  factory _$WalletStateCopyWith(_WalletState value, $Res Function(_WalletState) _then) = __$WalletStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, bool success, WalletEntity? wallet, Failure? failure
});




}
/// @nodoc
class __$WalletStateCopyWithImpl<$Res>
    implements _$WalletStateCopyWith<$Res> {
  __$WalletStateCopyWithImpl(this._self, this._then);

  final _WalletState _self;
  final $Res Function(_WalletState) _then;

/// Create a copy of WalletState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? success = null,Object? wallet = freezed,Object? failure = freezed,}) {
  return _then(_WalletState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,success: null == success ? _self.success : success // ignore: cast_nullable_to_non_nullable
as bool,wallet: freezed == wallet ? _self.wallet : wallet // ignore: cast_nullable_to_non_nullable
as WalletEntity?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}


}

// dart format on
