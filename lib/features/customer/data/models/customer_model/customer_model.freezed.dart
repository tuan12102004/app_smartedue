// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'customer_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CustomerModel {

@JsonKey(fromJson: toIntFromDynamic) int? get id; String? get avatar; String? get fullname; String? get birthday; String? get email; String? get phone; int? get gender;@JsonKey(name: 'province_id') int? get provinceId; String? get province;@JsonKey(name: 'ward_id') int? get wardId; String? get ward;@JsonKey(name: 'address') String? get customerType;// @JsonKey(name: 'customer_type') String? customerTypeChange,
@JsonKey(name: 'customer_type') List<CustomerCategoryModel>? get customerCategory;@JsonKey(name: 'area_id') int? get areaId;@JsonKey(name: 'unit_code') String? get unitCode; String? get area;@JsonKey(name: 'school_id') int? get schoolId; String? get school; String? get position; String? get notes;@JsonKey(name: 'customer_requirements') String? get customerRequirements;
/// Create a copy of CustomerModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomerModelCopyWith<CustomerModel> get copyWith => _$CustomerModelCopyWithImpl<CustomerModel>(this as CustomerModel, _$identity);

  /// Serializes this CustomerModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerModel&&(identical(other.id, id) || other.id == id)&&(identical(other.avatar, avatar) || other.avatar == avatar)&&(identical(other.fullname, fullname) || other.fullname == fullname)&&(identical(other.birthday, birthday) || other.birthday == birthday)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.provinceId, provinceId) || other.provinceId == provinceId)&&(identical(other.province, province) || other.province == province)&&(identical(other.wardId, wardId) || other.wardId == wardId)&&(identical(other.ward, ward) || other.ward == ward)&&(identical(other.customerType, customerType) || other.customerType == customerType)&&const DeepCollectionEquality().equals(other.customerCategory, customerCategory)&&(identical(other.areaId, areaId) || other.areaId == areaId)&&(identical(other.unitCode, unitCode) || other.unitCode == unitCode)&&(identical(other.area, area) || other.area == area)&&(identical(other.schoolId, schoolId) || other.schoolId == schoolId)&&(identical(other.school, school) || other.school == school)&&(identical(other.position, position) || other.position == position)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.customerRequirements, customerRequirements) || other.customerRequirements == customerRequirements));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,avatar,fullname,birthday,email,phone,gender,provinceId,province,wardId,ward,customerType,const DeepCollectionEquality().hash(customerCategory),areaId,unitCode,area,schoolId,school,position,notes,customerRequirements]);

@override
String toString() {
  return 'CustomerModel(id: $id, avatar: $avatar, fullname: $fullname, birthday: $birthday, email: $email, phone: $phone, gender: $gender, provinceId: $provinceId, province: $province, wardId: $wardId, ward: $ward, customerType: $customerType, customerCategory: $customerCategory, areaId: $areaId, unitCode: $unitCode, area: $area, schoolId: $schoolId, school: $school, position: $position, notes: $notes, customerRequirements: $customerRequirements)';
}


}

/// @nodoc
abstract mixin class $CustomerModelCopyWith<$Res>  {
  factory $CustomerModelCopyWith(CustomerModel value, $Res Function(CustomerModel) _then) = _$CustomerModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: toIntFromDynamic) int? id, String? avatar, String? fullname, String? birthday, String? email, String? phone, int? gender,@JsonKey(name: 'province_id') int? provinceId, String? province,@JsonKey(name: 'ward_id') int? wardId, String? ward,@JsonKey(name: 'address') String? customerType,@JsonKey(name: 'customer_type') List<CustomerCategoryModel>? customerCategory,@JsonKey(name: 'area_id') int? areaId,@JsonKey(name: 'unit_code') String? unitCode, String? area,@JsonKey(name: 'school_id') int? schoolId, String? school, String? position, String? notes,@JsonKey(name: 'customer_requirements') String? customerRequirements
});




}
/// @nodoc
class _$CustomerModelCopyWithImpl<$Res>
    implements $CustomerModelCopyWith<$Res> {
  _$CustomerModelCopyWithImpl(this._self, this._then);

  final CustomerModel _self;
  final $Res Function(CustomerModel) _then;

/// Create a copy of CustomerModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? avatar = freezed,Object? fullname = freezed,Object? birthday = freezed,Object? email = freezed,Object? phone = freezed,Object? gender = freezed,Object? provinceId = freezed,Object? province = freezed,Object? wardId = freezed,Object? ward = freezed,Object? customerType = freezed,Object? customerCategory = freezed,Object? areaId = freezed,Object? unitCode = freezed,Object? area = freezed,Object? schoolId = freezed,Object? school = freezed,Object? position = freezed,Object? notes = freezed,Object? customerRequirements = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,avatar: freezed == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as String?,fullname: freezed == fullname ? _self.fullname : fullname // ignore: cast_nullable_to_non_nullable
as String?,birthday: freezed == birthday ? _self.birthday : birthday // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as int?,provinceId: freezed == provinceId ? _self.provinceId : provinceId // ignore: cast_nullable_to_non_nullable
as int?,province: freezed == province ? _self.province : province // ignore: cast_nullable_to_non_nullable
as String?,wardId: freezed == wardId ? _self.wardId : wardId // ignore: cast_nullable_to_non_nullable
as int?,ward: freezed == ward ? _self.ward : ward // ignore: cast_nullable_to_non_nullable
as String?,customerType: freezed == customerType ? _self.customerType : customerType // ignore: cast_nullable_to_non_nullable
as String?,customerCategory: freezed == customerCategory ? _self.customerCategory : customerCategory // ignore: cast_nullable_to_non_nullable
as List<CustomerCategoryModel>?,areaId: freezed == areaId ? _self.areaId : areaId // ignore: cast_nullable_to_non_nullable
as int?,unitCode: freezed == unitCode ? _self.unitCode : unitCode // ignore: cast_nullable_to_non_nullable
as String?,area: freezed == area ? _self.area : area // ignore: cast_nullable_to_non_nullable
as String?,schoolId: freezed == schoolId ? _self.schoolId : schoolId // ignore: cast_nullable_to_non_nullable
as int?,school: freezed == school ? _self.school : school // ignore: cast_nullable_to_non_nullable
as String?,position: freezed == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,customerRequirements: freezed == customerRequirements ? _self.customerRequirements : customerRequirements // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CustomerModel].
extension CustomerModelPatterns on CustomerModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomerModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomerModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomerModel value)  $default,){
final _that = this;
switch (_that) {
case _CustomerModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomerModel value)?  $default,){
final _that = this;
switch (_that) {
case _CustomerModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: toIntFromDynamic)  int? id,  String? avatar,  String? fullname,  String? birthday,  String? email,  String? phone,  int? gender, @JsonKey(name: 'province_id')  int? provinceId,  String? province, @JsonKey(name: 'ward_id')  int? wardId,  String? ward, @JsonKey(name: 'address')  String? customerType, @JsonKey(name: 'customer_type')  List<CustomerCategoryModel>? customerCategory, @JsonKey(name: 'area_id')  int? areaId, @JsonKey(name: 'unit_code')  String? unitCode,  String? area, @JsonKey(name: 'school_id')  int? schoolId,  String? school,  String? position,  String? notes, @JsonKey(name: 'customer_requirements')  String? customerRequirements)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomerModel() when $default != null:
return $default(_that.id,_that.avatar,_that.fullname,_that.birthday,_that.email,_that.phone,_that.gender,_that.provinceId,_that.province,_that.wardId,_that.ward,_that.customerType,_that.customerCategory,_that.areaId,_that.unitCode,_that.area,_that.schoolId,_that.school,_that.position,_that.notes,_that.customerRequirements);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: toIntFromDynamic)  int? id,  String? avatar,  String? fullname,  String? birthday,  String? email,  String? phone,  int? gender, @JsonKey(name: 'province_id')  int? provinceId,  String? province, @JsonKey(name: 'ward_id')  int? wardId,  String? ward, @JsonKey(name: 'address')  String? customerType, @JsonKey(name: 'customer_type')  List<CustomerCategoryModel>? customerCategory, @JsonKey(name: 'area_id')  int? areaId, @JsonKey(name: 'unit_code')  String? unitCode,  String? area, @JsonKey(name: 'school_id')  int? schoolId,  String? school,  String? position,  String? notes, @JsonKey(name: 'customer_requirements')  String? customerRequirements)  $default,) {final _that = this;
switch (_that) {
case _CustomerModel():
return $default(_that.id,_that.avatar,_that.fullname,_that.birthday,_that.email,_that.phone,_that.gender,_that.provinceId,_that.province,_that.wardId,_that.ward,_that.customerType,_that.customerCategory,_that.areaId,_that.unitCode,_that.area,_that.schoolId,_that.school,_that.position,_that.notes,_that.customerRequirements);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: toIntFromDynamic)  int? id,  String? avatar,  String? fullname,  String? birthday,  String? email,  String? phone,  int? gender, @JsonKey(name: 'province_id')  int? provinceId,  String? province, @JsonKey(name: 'ward_id')  int? wardId,  String? ward, @JsonKey(name: 'address')  String? customerType, @JsonKey(name: 'customer_type')  List<CustomerCategoryModel>? customerCategory, @JsonKey(name: 'area_id')  int? areaId, @JsonKey(name: 'unit_code')  String? unitCode,  String? area, @JsonKey(name: 'school_id')  int? schoolId,  String? school,  String? position,  String? notes, @JsonKey(name: 'customer_requirements')  String? customerRequirements)?  $default,) {final _that = this;
switch (_that) {
case _CustomerModel() when $default != null:
return $default(_that.id,_that.avatar,_that.fullname,_that.birthday,_that.email,_that.phone,_that.gender,_that.provinceId,_that.province,_that.wardId,_that.ward,_that.customerType,_that.customerCategory,_that.areaId,_that.unitCode,_that.area,_that.schoolId,_that.school,_that.position,_that.notes,_that.customerRequirements);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CustomerModel implements CustomerModel {
  const _CustomerModel({@JsonKey(fromJson: toIntFromDynamic) required this.id, this.avatar, this.fullname, this.birthday, this.email, this.phone, this.gender, @JsonKey(name: 'province_id') this.provinceId, this.province, @JsonKey(name: 'ward_id') this.wardId, this.ward, @JsonKey(name: 'address') this.customerType, @JsonKey(name: 'customer_type') final  List<CustomerCategoryModel>? customerCategory, @JsonKey(name: 'area_id') this.areaId, @JsonKey(name: 'unit_code') this.unitCode, this.area, @JsonKey(name: 'school_id') this.schoolId, this.school, this.position, this.notes, @JsonKey(name: 'customer_requirements') this.customerRequirements}): _customerCategory = customerCategory;
  factory _CustomerModel.fromJson(Map<String, dynamic> json) => _$CustomerModelFromJson(json);

@override@JsonKey(fromJson: toIntFromDynamic) final  int? id;
@override final  String? avatar;
@override final  String? fullname;
@override final  String? birthday;
@override final  String? email;
@override final  String? phone;
@override final  int? gender;
@override@JsonKey(name: 'province_id') final  int? provinceId;
@override final  String? province;
@override@JsonKey(name: 'ward_id') final  int? wardId;
@override final  String? ward;
@override@JsonKey(name: 'address') final  String? customerType;
// @JsonKey(name: 'customer_type') String? customerTypeChange,
 final  List<CustomerCategoryModel>? _customerCategory;
// @JsonKey(name: 'customer_type') String? customerTypeChange,
@override@JsonKey(name: 'customer_type') List<CustomerCategoryModel>? get customerCategory {
  final value = _customerCategory;
  if (value == null) return null;
  if (_customerCategory is EqualUnmodifiableListView) return _customerCategory;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'area_id') final  int? areaId;
@override@JsonKey(name: 'unit_code') final  String? unitCode;
@override final  String? area;
@override@JsonKey(name: 'school_id') final  int? schoolId;
@override final  String? school;
@override final  String? position;
@override final  String? notes;
@override@JsonKey(name: 'customer_requirements') final  String? customerRequirements;

/// Create a copy of CustomerModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomerModelCopyWith<_CustomerModel> get copyWith => __$CustomerModelCopyWithImpl<_CustomerModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CustomerModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomerModel&&(identical(other.id, id) || other.id == id)&&(identical(other.avatar, avatar) || other.avatar == avatar)&&(identical(other.fullname, fullname) || other.fullname == fullname)&&(identical(other.birthday, birthday) || other.birthday == birthday)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.provinceId, provinceId) || other.provinceId == provinceId)&&(identical(other.province, province) || other.province == province)&&(identical(other.wardId, wardId) || other.wardId == wardId)&&(identical(other.ward, ward) || other.ward == ward)&&(identical(other.customerType, customerType) || other.customerType == customerType)&&const DeepCollectionEquality().equals(other._customerCategory, _customerCategory)&&(identical(other.areaId, areaId) || other.areaId == areaId)&&(identical(other.unitCode, unitCode) || other.unitCode == unitCode)&&(identical(other.area, area) || other.area == area)&&(identical(other.schoolId, schoolId) || other.schoolId == schoolId)&&(identical(other.school, school) || other.school == school)&&(identical(other.position, position) || other.position == position)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.customerRequirements, customerRequirements) || other.customerRequirements == customerRequirements));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,avatar,fullname,birthday,email,phone,gender,provinceId,province,wardId,ward,customerType,const DeepCollectionEquality().hash(_customerCategory),areaId,unitCode,area,schoolId,school,position,notes,customerRequirements]);

@override
String toString() {
  return 'CustomerModel(id: $id, avatar: $avatar, fullname: $fullname, birthday: $birthday, email: $email, phone: $phone, gender: $gender, provinceId: $provinceId, province: $province, wardId: $wardId, ward: $ward, customerType: $customerType, customerCategory: $customerCategory, areaId: $areaId, unitCode: $unitCode, area: $area, schoolId: $schoolId, school: $school, position: $position, notes: $notes, customerRequirements: $customerRequirements)';
}


}

/// @nodoc
abstract mixin class _$CustomerModelCopyWith<$Res> implements $CustomerModelCopyWith<$Res> {
  factory _$CustomerModelCopyWith(_CustomerModel value, $Res Function(_CustomerModel) _then) = __$CustomerModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: toIntFromDynamic) int? id, String? avatar, String? fullname, String? birthday, String? email, String? phone, int? gender,@JsonKey(name: 'province_id') int? provinceId, String? province,@JsonKey(name: 'ward_id') int? wardId, String? ward,@JsonKey(name: 'address') String? customerType,@JsonKey(name: 'customer_type') List<CustomerCategoryModel>? customerCategory,@JsonKey(name: 'area_id') int? areaId,@JsonKey(name: 'unit_code') String? unitCode, String? area,@JsonKey(name: 'school_id') int? schoolId, String? school, String? position, String? notes,@JsonKey(name: 'customer_requirements') String? customerRequirements
});




}
/// @nodoc
class __$CustomerModelCopyWithImpl<$Res>
    implements _$CustomerModelCopyWith<$Res> {
  __$CustomerModelCopyWithImpl(this._self, this._then);

  final _CustomerModel _self;
  final $Res Function(_CustomerModel) _then;

/// Create a copy of CustomerModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? avatar = freezed,Object? fullname = freezed,Object? birthday = freezed,Object? email = freezed,Object? phone = freezed,Object? gender = freezed,Object? provinceId = freezed,Object? province = freezed,Object? wardId = freezed,Object? ward = freezed,Object? customerType = freezed,Object? customerCategory = freezed,Object? areaId = freezed,Object? unitCode = freezed,Object? area = freezed,Object? schoolId = freezed,Object? school = freezed,Object? position = freezed,Object? notes = freezed,Object? customerRequirements = freezed,}) {
  return _then(_CustomerModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,avatar: freezed == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as String?,fullname: freezed == fullname ? _self.fullname : fullname // ignore: cast_nullable_to_non_nullable
as String?,birthday: freezed == birthday ? _self.birthday : birthday // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as int?,provinceId: freezed == provinceId ? _self.provinceId : provinceId // ignore: cast_nullable_to_non_nullable
as int?,province: freezed == province ? _self.province : province // ignore: cast_nullable_to_non_nullable
as String?,wardId: freezed == wardId ? _self.wardId : wardId // ignore: cast_nullable_to_non_nullable
as int?,ward: freezed == ward ? _self.ward : ward // ignore: cast_nullable_to_non_nullable
as String?,customerType: freezed == customerType ? _self.customerType : customerType // ignore: cast_nullable_to_non_nullable
as String?,customerCategory: freezed == customerCategory ? _self._customerCategory : customerCategory // ignore: cast_nullable_to_non_nullable
as List<CustomerCategoryModel>?,areaId: freezed == areaId ? _self.areaId : areaId // ignore: cast_nullable_to_non_nullable
as int?,unitCode: freezed == unitCode ? _self.unitCode : unitCode // ignore: cast_nullable_to_non_nullable
as String?,area: freezed == area ? _self.area : area // ignore: cast_nullable_to_non_nullable
as String?,schoolId: freezed == schoolId ? _self.schoolId : schoolId // ignore: cast_nullable_to_non_nullable
as int?,school: freezed == school ? _self.school : school // ignore: cast_nullable_to_non_nullable
as String?,position: freezed == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,customerRequirements: freezed == customerRequirements ? _self.customerRequirements : customerRequirements // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
