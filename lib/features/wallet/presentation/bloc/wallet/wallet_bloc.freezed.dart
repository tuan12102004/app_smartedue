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
mixin _$WalletState {

 bool get isLoading; bool get isRequestWithdrawSuccess; List<BankEntity>? get bankList; BalanceEntity? get balance; Failure? get failure;
/// Create a copy of WalletState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WalletStateCopyWith<WalletState> get copyWith => _$WalletStateCopyWithImpl<WalletState>(this as WalletState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WalletState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isRequestWithdrawSuccess, isRequestWithdrawSuccess) || other.isRequestWithdrawSuccess == isRequestWithdrawSuccess)&&const DeepCollectionEquality().equals(other.bankList, bankList)&&(identical(other.balance, balance) || other.balance == balance)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,isRequestWithdrawSuccess,const DeepCollectionEquality().hash(bankList),balance,failure);

@override
String toString() {
  return 'WalletState(isLoading: $isLoading, isRequestWithdrawSuccess: $isRequestWithdrawSuccess, bankList: $bankList, balance: $balance, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $WalletStateCopyWith<$Res>  {
  factory $WalletStateCopyWith(WalletState value, $Res Function(WalletState) _then) = _$WalletStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, bool isRequestWithdrawSuccess, List<BankEntity>? bankList, BalanceEntity? balance, Failure? failure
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
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? isRequestWithdrawSuccess = null,Object? bankList = freezed,Object? balance = freezed,Object? failure = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isRequestWithdrawSuccess: null == isRequestWithdrawSuccess ? _self.isRequestWithdrawSuccess : isRequestWithdrawSuccess // ignore: cast_nullable_to_non_nullable
as bool,bankList: freezed == bankList ? _self.bankList : bankList // ignore: cast_nullable_to_non_nullable
as List<BankEntity>?,balance: freezed == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as BalanceEntity?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  bool isRequestWithdrawSuccess,  List<BankEntity>? bankList,  BalanceEntity? balance,  Failure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WalletState() when $default != null:
return $default(_that.isLoading,_that.isRequestWithdrawSuccess,_that.bankList,_that.balance,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  bool isRequestWithdrawSuccess,  List<BankEntity>? bankList,  BalanceEntity? balance,  Failure? failure)  $default,) {final _that = this;
switch (_that) {
case _WalletState():
return $default(_that.isLoading,_that.isRequestWithdrawSuccess,_that.bankList,_that.balance,_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  bool isRequestWithdrawSuccess,  List<BankEntity>? bankList,  BalanceEntity? balance,  Failure? failure)?  $default,) {final _that = this;
switch (_that) {
case _WalletState() when $default != null:
return $default(_that.isLoading,_that.isRequestWithdrawSuccess,_that.bankList,_that.balance,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _WalletState implements WalletState {
  const _WalletState({this.isLoading = false, this.isRequestWithdrawSuccess = false, final  List<BankEntity>? bankList, this.balance, this.failure}): _bankList = bankList;
  

@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isRequestWithdrawSuccess;
 final  List<BankEntity>? _bankList;
@override List<BankEntity>? get bankList {
  final value = _bankList;
  if (value == null) return null;
  if (_bankList is EqualUnmodifiableListView) return _bankList;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  BalanceEntity? balance;
@override final  Failure? failure;

/// Create a copy of WalletState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WalletStateCopyWith<_WalletState> get copyWith => __$WalletStateCopyWithImpl<_WalletState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WalletState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isRequestWithdrawSuccess, isRequestWithdrawSuccess) || other.isRequestWithdrawSuccess == isRequestWithdrawSuccess)&&const DeepCollectionEquality().equals(other._bankList, _bankList)&&(identical(other.balance, balance) || other.balance == balance)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,isRequestWithdrawSuccess,const DeepCollectionEquality().hash(_bankList),balance,failure);

@override
String toString() {
  return 'WalletState(isLoading: $isLoading, isRequestWithdrawSuccess: $isRequestWithdrawSuccess, bankList: $bankList, balance: $balance, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$WalletStateCopyWith<$Res> implements $WalletStateCopyWith<$Res> {
  factory _$WalletStateCopyWith(_WalletState value, $Res Function(_WalletState) _then) = __$WalletStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, bool isRequestWithdrawSuccess, List<BankEntity>? bankList, BalanceEntity? balance, Failure? failure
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
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? isRequestWithdrawSuccess = null,Object? bankList = freezed,Object? balance = freezed,Object? failure = freezed,}) {
  return _then(_WalletState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isRequestWithdrawSuccess: null == isRequestWithdrawSuccess ? _self.isRequestWithdrawSuccess : isRequestWithdrawSuccess // ignore: cast_nullable_to_non_nullable
as bool,bankList: freezed == bankList ? _self._bankList : bankList // ignore: cast_nullable_to_non_nullable
as List<BankEntity>?,balance: freezed == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as BalanceEntity?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}


}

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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( GetAllBanks value)?  getAllBanks,TResult Function( GetBalance value)?  getBalance,TResult Function( RequestWithdraw value)?  requestWithdraw,required TResult orElse(),}){
final _that = this;
switch (_that) {
case GetAllBanks() when getAllBanks != null:
return getAllBanks(_that);case GetBalance() when getBalance != null:
return getBalance(_that);case RequestWithdraw() when requestWithdraw != null:
return requestWithdraw(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( GetAllBanks value)  getAllBanks,required TResult Function( GetBalance value)  getBalance,required TResult Function( RequestWithdraw value)  requestWithdraw,}){
final _that = this;
switch (_that) {
case GetAllBanks():
return getAllBanks(_that);case GetBalance():
return getBalance(_that);case RequestWithdraw():
return requestWithdraw(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( GetAllBanks value)?  getAllBanks,TResult? Function( GetBalance value)?  getBalance,TResult? Function( RequestWithdraw value)?  requestWithdraw,}){
final _that = this;
switch (_that) {
case GetAllBanks() when getAllBanks != null:
return getAllBanks(_that);case GetBalance() when getBalance != null:
return getBalance(_that);case RequestWithdraw() when requestWithdraw != null:
return requestWithdraw(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  getAllBanks,TResult Function()?  getBalance,TResult Function( double amount,  int bankId,  String bankAccountNumber)?  requestWithdraw,required TResult orElse(),}) {final _that = this;
switch (_that) {
case GetAllBanks() when getAllBanks != null:
return getAllBanks();case GetBalance() when getBalance != null:
return getBalance();case RequestWithdraw() when requestWithdraw != null:
return requestWithdraw(_that.amount,_that.bankId,_that.bankAccountNumber);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  getAllBanks,required TResult Function()  getBalance,required TResult Function( double amount,  int bankId,  String bankAccountNumber)  requestWithdraw,}) {final _that = this;
switch (_that) {
case GetAllBanks():
return getAllBanks();case GetBalance():
return getBalance();case RequestWithdraw():
return requestWithdraw(_that.amount,_that.bankId,_that.bankAccountNumber);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  getAllBanks,TResult? Function()?  getBalance,TResult? Function( double amount,  int bankId,  String bankAccountNumber)?  requestWithdraw,}) {final _that = this;
switch (_that) {
case GetAllBanks() when getAllBanks != null:
return getAllBanks();case GetBalance() when getBalance != null:
return getBalance();case RequestWithdraw() when requestWithdraw != null:
return requestWithdraw(_that.amount,_that.bankId,_that.bankAccountNumber);case _:
  return null;

}
}

}

/// @nodoc


class GetAllBanks implements WalletEvent {
  const GetAllBanks();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetAllBanks);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'WalletEvent.getAllBanks()';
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


class RequestWithdraw implements WalletEvent {
  const RequestWithdraw({required this.amount, required this.bankId, required this.bankAccountNumber});
  

 final  double amount;
 final  int bankId;
 final  String bankAccountNumber;

/// Create a copy of WalletEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RequestWithdrawCopyWith<RequestWithdraw> get copyWith => _$RequestWithdrawCopyWithImpl<RequestWithdraw>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RequestWithdraw&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.bankId, bankId) || other.bankId == bankId)&&(identical(other.bankAccountNumber, bankAccountNumber) || other.bankAccountNumber == bankAccountNumber));
}


@override
int get hashCode => Object.hash(runtimeType,amount,bankId,bankAccountNumber);

@override
String toString() {
  return 'WalletEvent.requestWithdraw(amount: $amount, bankId: $bankId, bankAccountNumber: $bankAccountNumber)';
}


}

/// @nodoc
abstract mixin class $RequestWithdrawCopyWith<$Res> implements $WalletEventCopyWith<$Res> {
  factory $RequestWithdrawCopyWith(RequestWithdraw value, $Res Function(RequestWithdraw) _then) = _$RequestWithdrawCopyWithImpl;
@useResult
$Res call({
 double amount, int bankId, String bankAccountNumber
});




}
/// @nodoc
class _$RequestWithdrawCopyWithImpl<$Res>
    implements $RequestWithdrawCopyWith<$Res> {
  _$RequestWithdrawCopyWithImpl(this._self, this._then);

  final RequestWithdraw _self;
  final $Res Function(RequestWithdraw) _then;

/// Create a copy of WalletEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? amount = null,Object? bankId = null,Object? bankAccountNumber = null,}) {
  return _then(RequestWithdraw(
amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double,bankId: null == bankId ? _self.bankId : bankId // ignore: cast_nullable_to_non_nullable
as int,bankAccountNumber: null == bankAccountNumber ? _self.bankAccountNumber : bankAccountNumber // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
