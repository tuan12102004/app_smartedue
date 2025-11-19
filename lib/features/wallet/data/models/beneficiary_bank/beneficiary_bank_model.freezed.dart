// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'beneficiary_bank_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BeneficiaryBankModel {

 int? get bankId; String? get bankName; String? get bankAccountNumber;
/// Create a copy of BeneficiaryBankModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BeneficiaryBankModelCopyWith<BeneficiaryBankModel> get copyWith => _$BeneficiaryBankModelCopyWithImpl<BeneficiaryBankModel>(this as BeneficiaryBankModel, _$identity);

  /// Serializes this BeneficiaryBankModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BeneficiaryBankModel&&(identical(other.bankId, bankId) || other.bankId == bankId)&&(identical(other.bankName, bankName) || other.bankName == bankName)&&(identical(other.bankAccountNumber, bankAccountNumber) || other.bankAccountNumber == bankAccountNumber));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,bankId,bankName,bankAccountNumber);

@override
String toString() {
  return 'BeneficiaryBankModel(bankId: $bankId, bankName: $bankName, bankAccountNumber: $bankAccountNumber)';
}


}

/// @nodoc
abstract mixin class $BeneficiaryBankModelCopyWith<$Res>  {
  factory $BeneficiaryBankModelCopyWith(BeneficiaryBankModel value, $Res Function(BeneficiaryBankModel) _then) = _$BeneficiaryBankModelCopyWithImpl;
@useResult
$Res call({
 int? bankId, String? bankName, String? bankAccountNumber
});




}
/// @nodoc
class _$BeneficiaryBankModelCopyWithImpl<$Res>
    implements $BeneficiaryBankModelCopyWith<$Res> {
  _$BeneficiaryBankModelCopyWithImpl(this._self, this._then);

  final BeneficiaryBankModel _self;
  final $Res Function(BeneficiaryBankModel) _then;

/// Create a copy of BeneficiaryBankModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bankId = freezed,Object? bankName = freezed,Object? bankAccountNumber = freezed,}) {
  return _then(_self.copyWith(
bankId: freezed == bankId ? _self.bankId : bankId // ignore: cast_nullable_to_non_nullable
as int?,bankName: freezed == bankName ? _self.bankName : bankName // ignore: cast_nullable_to_non_nullable
as String?,bankAccountNumber: freezed == bankAccountNumber ? _self.bankAccountNumber : bankAccountNumber // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BeneficiaryBankModel].
extension BeneficiaryBankModelPatterns on BeneficiaryBankModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BeneficiaryBankModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BeneficiaryBankModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BeneficiaryBankModel value)  $default,){
final _that = this;
switch (_that) {
case _BeneficiaryBankModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BeneficiaryBankModel value)?  $default,){
final _that = this;
switch (_that) {
case _BeneficiaryBankModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? bankId,  String? bankName,  String? bankAccountNumber)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BeneficiaryBankModel() when $default != null:
return $default(_that.bankId,_that.bankName,_that.bankAccountNumber);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? bankId,  String? bankName,  String? bankAccountNumber)  $default,) {final _that = this;
switch (_that) {
case _BeneficiaryBankModel():
return $default(_that.bankId,_that.bankName,_that.bankAccountNumber);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? bankId,  String? bankName,  String? bankAccountNumber)?  $default,) {final _that = this;
switch (_that) {
case _BeneficiaryBankModel() when $default != null:
return $default(_that.bankId,_that.bankName,_that.bankAccountNumber);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BeneficiaryBankModel implements BeneficiaryBankModel {
   _BeneficiaryBankModel({required this.bankId, required this.bankName, required this.bankAccountNumber});
  factory _BeneficiaryBankModel.fromJson(Map<String, dynamic> json) => _$BeneficiaryBankModelFromJson(json);

@override final  int? bankId;
@override final  String? bankName;
@override final  String? bankAccountNumber;

/// Create a copy of BeneficiaryBankModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BeneficiaryBankModelCopyWith<_BeneficiaryBankModel> get copyWith => __$BeneficiaryBankModelCopyWithImpl<_BeneficiaryBankModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BeneficiaryBankModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BeneficiaryBankModel&&(identical(other.bankId, bankId) || other.bankId == bankId)&&(identical(other.bankName, bankName) || other.bankName == bankName)&&(identical(other.bankAccountNumber, bankAccountNumber) || other.bankAccountNumber == bankAccountNumber));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,bankId,bankName,bankAccountNumber);

@override
String toString() {
  return 'BeneficiaryBankModel(bankId: $bankId, bankName: $bankName, bankAccountNumber: $bankAccountNumber)';
}


}

/// @nodoc
abstract mixin class _$BeneficiaryBankModelCopyWith<$Res> implements $BeneficiaryBankModelCopyWith<$Res> {
  factory _$BeneficiaryBankModelCopyWith(_BeneficiaryBankModel value, $Res Function(_BeneficiaryBankModel) _then) = __$BeneficiaryBankModelCopyWithImpl;
@override @useResult
$Res call({
 int? bankId, String? bankName, String? bankAccountNumber
});




}
/// @nodoc
class __$BeneficiaryBankModelCopyWithImpl<$Res>
    implements _$BeneficiaryBankModelCopyWith<$Res> {
  __$BeneficiaryBankModelCopyWithImpl(this._self, this._then);

  final _BeneficiaryBankModel _self;
  final $Res Function(_BeneficiaryBankModel) _then;

/// Create a copy of BeneficiaryBankModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bankId = freezed,Object? bankName = freezed,Object? bankAccountNumber = freezed,}) {
  return _then(_BeneficiaryBankModel(
bankId: freezed == bankId ? _self.bankId : bankId // ignore: cast_nullable_to_non_nullable
as int?,bankName: freezed == bankName ? _self.bankName : bankName // ignore: cast_nullable_to_non_nullable
as String?,bankAccountNumber: freezed == bankAccountNumber ? _self.bankAccountNumber : bankAccountNumber // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
