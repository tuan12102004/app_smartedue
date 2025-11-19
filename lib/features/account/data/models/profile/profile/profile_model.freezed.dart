// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProfileModel {

@JsonKey(fromJson: toIntFromDynamic) int? get id; String? get fullname; String? get phone; String? get email;@JsonKey(fromJson: toIntFromDynamic) int? get gender;@JsonKey(fromJson: toDateTimeFromDynamic) DateTime? get birthday; String? get avatar;@JsonKey(fromJson: toIntFromDynamic) int? get status; String? get address;@JsonKey(fromJson: toDateTimeFromDynamic) DateTime? get createdAt; String? get ward; String? get province; BankModel? get bank; String? get bankAccountName; String? get bankAccountNumber;
/// Create a copy of ProfileModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileModelCopyWith<ProfileModel> get copyWith => _$ProfileModelCopyWithImpl<ProfileModel>(this as ProfileModel, _$identity);

  /// Serializes this ProfileModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileModel&&(identical(other.id, id) || other.id == id)&&(identical(other.fullname, fullname) || other.fullname == fullname)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.birthday, birthday) || other.birthday == birthday)&&(identical(other.avatar, avatar) || other.avatar == avatar)&&(identical(other.status, status) || other.status == status)&&(identical(other.address, address) || other.address == address)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.ward, ward) || other.ward == ward)&&(identical(other.province, province) || other.province == province)&&(identical(other.bank, bank) || other.bank == bank)&&(identical(other.bankAccountName, bankAccountName) || other.bankAccountName == bankAccountName)&&(identical(other.bankAccountNumber, bankAccountNumber) || other.bankAccountNumber == bankAccountNumber));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,fullname,phone,email,gender,birthday,avatar,status,address,createdAt,ward,province,bank,bankAccountName,bankAccountNumber);

@override
String toString() {
  return 'ProfileModel(id: $id, fullname: $fullname, phone: $phone, email: $email, gender: $gender, birthday: $birthday, avatar: $avatar, status: $status, address: $address, createdAt: $createdAt, ward: $ward, province: $province, bank: $bank, bankAccountName: $bankAccountName, bankAccountNumber: $bankAccountNumber)';
}


}

/// @nodoc
abstract mixin class $ProfileModelCopyWith<$Res>  {
  factory $ProfileModelCopyWith(ProfileModel value, $Res Function(ProfileModel) _then) = _$ProfileModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: toIntFromDynamic) int? id, String? fullname, String? phone, String? email,@JsonKey(fromJson: toIntFromDynamic) int? gender,@JsonKey(fromJson: toDateTimeFromDynamic) DateTime? birthday, String? avatar,@JsonKey(fromJson: toIntFromDynamic) int? status, String? address,@JsonKey(fromJson: toDateTimeFromDynamic) DateTime? createdAt, String? ward, String? province, BankModel? bank, String? bankAccountName, String? bankAccountNumber
});


$BankModelCopyWith<$Res>? get bank;

}
/// @nodoc
class _$ProfileModelCopyWithImpl<$Res>
    implements $ProfileModelCopyWith<$Res> {
  _$ProfileModelCopyWithImpl(this._self, this._then);

  final ProfileModel _self;
  final $Res Function(ProfileModel) _then;

/// Create a copy of ProfileModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? fullname = freezed,Object? phone = freezed,Object? email = freezed,Object? gender = freezed,Object? birthday = freezed,Object? avatar = freezed,Object? status = freezed,Object? address = freezed,Object? createdAt = freezed,Object? ward = freezed,Object? province = freezed,Object? bank = freezed,Object? bankAccountName = freezed,Object? bankAccountNumber = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,fullname: freezed == fullname ? _self.fullname : fullname // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as int?,birthday: freezed == birthday ? _self.birthday : birthday // ignore: cast_nullable_to_non_nullable
as DateTime?,avatar: freezed == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as int?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,ward: freezed == ward ? _self.ward : ward // ignore: cast_nullable_to_non_nullable
as String?,province: freezed == province ? _self.province : province // ignore: cast_nullable_to_non_nullable
as String?,bank: freezed == bank ? _self.bank : bank // ignore: cast_nullable_to_non_nullable
as BankModel?,bankAccountName: freezed == bankAccountName ? _self.bankAccountName : bankAccountName // ignore: cast_nullable_to_non_nullable
as String?,bankAccountNumber: freezed == bankAccountNumber ? _self.bankAccountNumber : bankAccountNumber // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of ProfileModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BankModelCopyWith<$Res>? get bank {
    if (_self.bank == null) {
    return null;
  }

  return $BankModelCopyWith<$Res>(_self.bank!, (value) {
    return _then(_self.copyWith(bank: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProfileModel].
extension ProfileModelPatterns on ProfileModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileModel value)  $default,){
final _that = this;
switch (_that) {
case _ProfileModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileModel value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: toIntFromDynamic)  int? id,  String? fullname,  String? phone,  String? email, @JsonKey(fromJson: toIntFromDynamic)  int? gender, @JsonKey(fromJson: toDateTimeFromDynamic)  DateTime? birthday,  String? avatar, @JsonKey(fromJson: toIntFromDynamic)  int? status,  String? address, @JsonKey(fromJson: toDateTimeFromDynamic)  DateTime? createdAt,  String? ward,  String? province,  BankModel? bank,  String? bankAccountName,  String? bankAccountNumber)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileModel() when $default != null:
return $default(_that.id,_that.fullname,_that.phone,_that.email,_that.gender,_that.birthday,_that.avatar,_that.status,_that.address,_that.createdAt,_that.ward,_that.province,_that.bank,_that.bankAccountName,_that.bankAccountNumber);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: toIntFromDynamic)  int? id,  String? fullname,  String? phone,  String? email, @JsonKey(fromJson: toIntFromDynamic)  int? gender, @JsonKey(fromJson: toDateTimeFromDynamic)  DateTime? birthday,  String? avatar, @JsonKey(fromJson: toIntFromDynamic)  int? status,  String? address, @JsonKey(fromJson: toDateTimeFromDynamic)  DateTime? createdAt,  String? ward,  String? province,  BankModel? bank,  String? bankAccountName,  String? bankAccountNumber)  $default,) {final _that = this;
switch (_that) {
case _ProfileModel():
return $default(_that.id,_that.fullname,_that.phone,_that.email,_that.gender,_that.birthday,_that.avatar,_that.status,_that.address,_that.createdAt,_that.ward,_that.province,_that.bank,_that.bankAccountName,_that.bankAccountNumber);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: toIntFromDynamic)  int? id,  String? fullname,  String? phone,  String? email, @JsonKey(fromJson: toIntFromDynamic)  int? gender, @JsonKey(fromJson: toDateTimeFromDynamic)  DateTime? birthday,  String? avatar, @JsonKey(fromJson: toIntFromDynamic)  int? status,  String? address, @JsonKey(fromJson: toDateTimeFromDynamic)  DateTime? createdAt,  String? ward,  String? province,  BankModel? bank,  String? bankAccountName,  String? bankAccountNumber)?  $default,) {final _that = this;
switch (_that) {
case _ProfileModel() when $default != null:
return $default(_that.id,_that.fullname,_that.phone,_that.email,_that.gender,_that.birthday,_that.avatar,_that.status,_that.address,_that.createdAt,_that.ward,_that.province,_that.bank,_that.bankAccountName,_that.bankAccountNumber);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProfileModel implements ProfileModel {
   _ProfileModel({@JsonKey(fromJson: toIntFromDynamic) required this.id, required this.fullname, required this.phone, required this.email, @JsonKey(fromJson: toIntFromDynamic) required this.gender, @JsonKey(fromJson: toDateTimeFromDynamic) required this.birthday, required this.avatar, @JsonKey(fromJson: toIntFromDynamic) required this.status, required this.address, @JsonKey(fromJson: toDateTimeFromDynamic) required this.createdAt, required this.ward, required this.province, required this.bank, required this.bankAccountName, required this.bankAccountNumber});
  factory _ProfileModel.fromJson(Map<String, dynamic> json) => _$ProfileModelFromJson(json);

@override@JsonKey(fromJson: toIntFromDynamic) final  int? id;
@override final  String? fullname;
@override final  String? phone;
@override final  String? email;
@override@JsonKey(fromJson: toIntFromDynamic) final  int? gender;
@override@JsonKey(fromJson: toDateTimeFromDynamic) final  DateTime? birthday;
@override final  String? avatar;
@override@JsonKey(fromJson: toIntFromDynamic) final  int? status;
@override final  String? address;
@override@JsonKey(fromJson: toDateTimeFromDynamic) final  DateTime? createdAt;
@override final  String? ward;
@override final  String? province;
@override final  BankModel? bank;
@override final  String? bankAccountName;
@override final  String? bankAccountNumber;

/// Create a copy of ProfileModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileModelCopyWith<_ProfileModel> get copyWith => __$ProfileModelCopyWithImpl<_ProfileModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProfileModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileModel&&(identical(other.id, id) || other.id == id)&&(identical(other.fullname, fullname) || other.fullname == fullname)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.birthday, birthday) || other.birthday == birthday)&&(identical(other.avatar, avatar) || other.avatar == avatar)&&(identical(other.status, status) || other.status == status)&&(identical(other.address, address) || other.address == address)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.ward, ward) || other.ward == ward)&&(identical(other.province, province) || other.province == province)&&(identical(other.bank, bank) || other.bank == bank)&&(identical(other.bankAccountName, bankAccountName) || other.bankAccountName == bankAccountName)&&(identical(other.bankAccountNumber, bankAccountNumber) || other.bankAccountNumber == bankAccountNumber));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,fullname,phone,email,gender,birthday,avatar,status,address,createdAt,ward,province,bank,bankAccountName,bankAccountNumber);

@override
String toString() {
  return 'ProfileModel(id: $id, fullname: $fullname, phone: $phone, email: $email, gender: $gender, birthday: $birthday, avatar: $avatar, status: $status, address: $address, createdAt: $createdAt, ward: $ward, province: $province, bank: $bank, bankAccountName: $bankAccountName, bankAccountNumber: $bankAccountNumber)';
}


}

/// @nodoc
abstract mixin class _$ProfileModelCopyWith<$Res> implements $ProfileModelCopyWith<$Res> {
  factory _$ProfileModelCopyWith(_ProfileModel value, $Res Function(_ProfileModel) _then) = __$ProfileModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: toIntFromDynamic) int? id, String? fullname, String? phone, String? email,@JsonKey(fromJson: toIntFromDynamic) int? gender,@JsonKey(fromJson: toDateTimeFromDynamic) DateTime? birthday, String? avatar,@JsonKey(fromJson: toIntFromDynamic) int? status, String? address,@JsonKey(fromJson: toDateTimeFromDynamic) DateTime? createdAt, String? ward, String? province, BankModel? bank, String? bankAccountName, String? bankAccountNumber
});


@override $BankModelCopyWith<$Res>? get bank;

}
/// @nodoc
class __$ProfileModelCopyWithImpl<$Res>
    implements _$ProfileModelCopyWith<$Res> {
  __$ProfileModelCopyWithImpl(this._self, this._then);

  final _ProfileModel _self;
  final $Res Function(_ProfileModel) _then;

/// Create a copy of ProfileModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? fullname = freezed,Object? phone = freezed,Object? email = freezed,Object? gender = freezed,Object? birthday = freezed,Object? avatar = freezed,Object? status = freezed,Object? address = freezed,Object? createdAt = freezed,Object? ward = freezed,Object? province = freezed,Object? bank = freezed,Object? bankAccountName = freezed,Object? bankAccountNumber = freezed,}) {
  return _then(_ProfileModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,fullname: freezed == fullname ? _self.fullname : fullname // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as int?,birthday: freezed == birthday ? _self.birthday : birthday // ignore: cast_nullable_to_non_nullable
as DateTime?,avatar: freezed == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as int?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,ward: freezed == ward ? _self.ward : ward // ignore: cast_nullable_to_non_nullable
as String?,province: freezed == province ? _self.province : province // ignore: cast_nullable_to_non_nullable
as String?,bank: freezed == bank ? _self.bank : bank // ignore: cast_nullable_to_non_nullable
as BankModel?,bankAccountName: freezed == bankAccountName ? _self.bankAccountName : bankAccountName // ignore: cast_nullable_to_non_nullable
as String?,bankAccountNumber: freezed == bankAccountNumber ? _self.bankAccountNumber : bankAccountNumber // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of ProfileModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BankModelCopyWith<$Res>? get bank {
    if (_self.bank == null) {
    return null;
  }

  return $BankModelCopyWith<$Res>(_self.bank!, (value) {
    return _then(_self.copyWith(bank: value));
  });
}
}

// dart format on
