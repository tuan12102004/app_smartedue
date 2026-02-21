// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bank_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BankModel {

 int? get id; String? get code; String? get name; String? get bin; String? get shortName; String? get logo;@JsonKey(name: 'transfer_supported') int? get transferSupported;@JsonKey(name: 'lookup_supported') int? get lookupSupported; int? get support;@JsonKey(name: 'is_transfer') int? get isTransfer;@JsonKey(name: 'swift_code') String? get swiftCode;
/// Create a copy of BankModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BankModelCopyWith<BankModel> get copyWith => _$BankModelCopyWithImpl<BankModel>(this as BankModel, _$identity);

  /// Serializes this BankModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BankModel&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.bin, bin) || other.bin == bin)&&(identical(other.shortName, shortName) || other.shortName == shortName)&&(identical(other.logo, logo) || other.logo == logo)&&(identical(other.transferSupported, transferSupported) || other.transferSupported == transferSupported)&&(identical(other.lookupSupported, lookupSupported) || other.lookupSupported == lookupSupported)&&(identical(other.support, support) || other.support == support)&&(identical(other.isTransfer, isTransfer) || other.isTransfer == isTransfer)&&(identical(other.swiftCode, swiftCode) || other.swiftCode == swiftCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,code,name,bin,shortName,logo,transferSupported,lookupSupported,support,isTransfer,swiftCode);

@override
String toString() {
  return 'BankModel(id: $id, code: $code, name: $name, bin: $bin, shortName: $shortName, logo: $logo, transferSupported: $transferSupported, lookupSupported: $lookupSupported, support: $support, isTransfer: $isTransfer, swiftCode: $swiftCode)';
}


}

/// @nodoc
abstract mixin class $BankModelCopyWith<$Res>  {
  factory $BankModelCopyWith(BankModel value, $Res Function(BankModel) _then) = _$BankModelCopyWithImpl;
@useResult
$Res call({
 int? id, String? code, String? name, String? bin, String? shortName, String? logo,@JsonKey(name: 'transfer_supported') int? transferSupported,@JsonKey(name: 'lookup_supported') int? lookupSupported, int? support,@JsonKey(name: 'is_transfer') int? isTransfer,@JsonKey(name: 'swift_code') String? swiftCode
});




}
/// @nodoc
class _$BankModelCopyWithImpl<$Res>
    implements $BankModelCopyWith<$Res> {
  _$BankModelCopyWithImpl(this._self, this._then);

  final BankModel _self;
  final $Res Function(BankModel) _then;

/// Create a copy of BankModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? code = freezed,Object? name = freezed,Object? bin = freezed,Object? shortName = freezed,Object? logo = freezed,Object? transferSupported = freezed,Object? lookupSupported = freezed,Object? support = freezed,Object? isTransfer = freezed,Object? swiftCode = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,bin: freezed == bin ? _self.bin : bin // ignore: cast_nullable_to_non_nullable
as String?,shortName: freezed == shortName ? _self.shortName : shortName // ignore: cast_nullable_to_non_nullable
as String?,logo: freezed == logo ? _self.logo : logo // ignore: cast_nullable_to_non_nullable
as String?,transferSupported: freezed == transferSupported ? _self.transferSupported : transferSupported // ignore: cast_nullable_to_non_nullable
as int?,lookupSupported: freezed == lookupSupported ? _self.lookupSupported : lookupSupported // ignore: cast_nullable_to_non_nullable
as int?,support: freezed == support ? _self.support : support // ignore: cast_nullable_to_non_nullable
as int?,isTransfer: freezed == isTransfer ? _self.isTransfer : isTransfer // ignore: cast_nullable_to_non_nullable
as int?,swiftCode: freezed == swiftCode ? _self.swiftCode : swiftCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BankModel].
extension BankModelPatterns on BankModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BankModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BankModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BankModel value)  $default,){
final _that = this;
switch (_that) {
case _BankModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BankModel value)?  $default,){
final _that = this;
switch (_that) {
case _BankModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  String? code,  String? name,  String? bin,  String? shortName,  String? logo, @JsonKey(name: 'transfer_supported')  int? transferSupported, @JsonKey(name: 'lookup_supported')  int? lookupSupported,  int? support, @JsonKey(name: 'is_transfer')  int? isTransfer, @JsonKey(name: 'swift_code')  String? swiftCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BankModel() when $default != null:
return $default(_that.id,_that.code,_that.name,_that.bin,_that.shortName,_that.logo,_that.transferSupported,_that.lookupSupported,_that.support,_that.isTransfer,_that.swiftCode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  String? code,  String? name,  String? bin,  String? shortName,  String? logo, @JsonKey(name: 'transfer_supported')  int? transferSupported, @JsonKey(name: 'lookup_supported')  int? lookupSupported,  int? support, @JsonKey(name: 'is_transfer')  int? isTransfer, @JsonKey(name: 'swift_code')  String? swiftCode)  $default,) {final _that = this;
switch (_that) {
case _BankModel():
return $default(_that.id,_that.code,_that.name,_that.bin,_that.shortName,_that.logo,_that.transferSupported,_that.lookupSupported,_that.support,_that.isTransfer,_that.swiftCode);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  String? code,  String? name,  String? bin,  String? shortName,  String? logo, @JsonKey(name: 'transfer_supported')  int? transferSupported, @JsonKey(name: 'lookup_supported')  int? lookupSupported,  int? support, @JsonKey(name: 'is_transfer')  int? isTransfer, @JsonKey(name: 'swift_code')  String? swiftCode)?  $default,) {final _that = this;
switch (_that) {
case _BankModel() when $default != null:
return $default(_that.id,_that.code,_that.name,_that.bin,_that.shortName,_that.logo,_that.transferSupported,_that.lookupSupported,_that.support,_that.isTransfer,_that.swiftCode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BankModel implements BankModel {
  const _BankModel({this.id, this.code, this.name, this.bin, this.shortName, this.logo, @JsonKey(name: 'transfer_supported') this.transferSupported, @JsonKey(name: 'lookup_supported') this.lookupSupported, this.support, @JsonKey(name: 'is_transfer') this.isTransfer, @JsonKey(name: 'swift_code') this.swiftCode});
  factory _BankModel.fromJson(Map<String, dynamic> json) => _$BankModelFromJson(json);

@override final  int? id;
@override final  String? code;
@override final  String? name;
@override final  String? bin;
@override final  String? shortName;
@override final  String? logo;
@override@JsonKey(name: 'transfer_supported') final  int? transferSupported;
@override@JsonKey(name: 'lookup_supported') final  int? lookupSupported;
@override final  int? support;
@override@JsonKey(name: 'is_transfer') final  int? isTransfer;
@override@JsonKey(name: 'swift_code') final  String? swiftCode;

/// Create a copy of BankModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BankModelCopyWith<_BankModel> get copyWith => __$BankModelCopyWithImpl<_BankModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BankModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BankModel&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.bin, bin) || other.bin == bin)&&(identical(other.shortName, shortName) || other.shortName == shortName)&&(identical(other.logo, logo) || other.logo == logo)&&(identical(other.transferSupported, transferSupported) || other.transferSupported == transferSupported)&&(identical(other.lookupSupported, lookupSupported) || other.lookupSupported == lookupSupported)&&(identical(other.support, support) || other.support == support)&&(identical(other.isTransfer, isTransfer) || other.isTransfer == isTransfer)&&(identical(other.swiftCode, swiftCode) || other.swiftCode == swiftCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,code,name,bin,shortName,logo,transferSupported,lookupSupported,support,isTransfer,swiftCode);

@override
String toString() {
  return 'BankModel(id: $id, code: $code, name: $name, bin: $bin, shortName: $shortName, logo: $logo, transferSupported: $transferSupported, lookupSupported: $lookupSupported, support: $support, isTransfer: $isTransfer, swiftCode: $swiftCode)';
}


}

/// @nodoc
abstract mixin class _$BankModelCopyWith<$Res> implements $BankModelCopyWith<$Res> {
  factory _$BankModelCopyWith(_BankModel value, $Res Function(_BankModel) _then) = __$BankModelCopyWithImpl;
@override @useResult
$Res call({
 int? id, String? code, String? name, String? bin, String? shortName, String? logo,@JsonKey(name: 'transfer_supported') int? transferSupported,@JsonKey(name: 'lookup_supported') int? lookupSupported, int? support,@JsonKey(name: 'is_transfer') int? isTransfer,@JsonKey(name: 'swift_code') String? swiftCode
});




}
/// @nodoc
class __$BankModelCopyWithImpl<$Res>
    implements _$BankModelCopyWith<$Res> {
  __$BankModelCopyWithImpl(this._self, this._then);

  final _BankModel _self;
  final $Res Function(_BankModel) _then;

/// Create a copy of BankModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? code = freezed,Object? name = freezed,Object? bin = freezed,Object? shortName = freezed,Object? logo = freezed,Object? transferSupported = freezed,Object? lookupSupported = freezed,Object? support = freezed,Object? isTransfer = freezed,Object? swiftCode = freezed,}) {
  return _then(_BankModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,bin: freezed == bin ? _self.bin : bin // ignore: cast_nullable_to_non_nullable
as String?,shortName: freezed == shortName ? _self.shortName : shortName // ignore: cast_nullable_to_non_nullable
as String?,logo: freezed == logo ? _self.logo : logo // ignore: cast_nullable_to_non_nullable
as String?,transferSupported: freezed == transferSupported ? _self.transferSupported : transferSupported // ignore: cast_nullable_to_non_nullable
as int?,lookupSupported: freezed == lookupSupported ? _self.lookupSupported : lookupSupported // ignore: cast_nullable_to_non_nullable
as int?,support: freezed == support ? _self.support : support // ignore: cast_nullable_to_non_nullable
as int?,isTransfer: freezed == isTransfer ? _self.isTransfer : isTransfer // ignore: cast_nullable_to_non_nullable
as int?,swiftCode: freezed == swiftCode ? _self.swiftCode : swiftCode // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
