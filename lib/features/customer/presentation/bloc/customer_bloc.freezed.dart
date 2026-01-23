// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'customer_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CustomerEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CustomerEvent()';
}


}

/// @nodoc
class $CustomerEventCopyWith<$Res>  {
$CustomerEventCopyWith(CustomerEvent _, $Res Function(CustomerEvent) __);
}


/// Adds pattern-matching-related methods to [CustomerEvent].
extension CustomerEventPatterns on CustomerEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( FetchSchools value)?  fetchSchools,TResult Function( FetchProvinces value)?  fetchProvinces,TResult Function( FetchWards value)?  fetchWards,TResult Function( FetchAreas value)?  fetchAreas,TResult Function( FetchCustomerCategories value)?  fetchCustomerCategories,TResult Function( AddNewCustomer value)?  addNewCustomer,TResult Function( UpdateProfileCustomer value)?  updateProfileCustomer,TResult Function( GetDetailCustomer value)?  getDetailCustomer,TResult Function( ResetSearch value)?  resetSearch,TResult Function( CheckEmailPhone value)?  checkEmailPhone,TResult Function( ResetEmailPhoneStatus value)?  resetEmailPhoneStatus,TResult Function( SearchCustomerByPhone value)?  searchCustomerByPhone,TResult Function( ResetCustomerDetail value)?  resetCustomerDetail,required TResult orElse(),}){
final _that = this;
switch (_that) {
case FetchSchools() when fetchSchools != null:
return fetchSchools(_that);case FetchProvinces() when fetchProvinces != null:
return fetchProvinces(_that);case FetchWards() when fetchWards != null:
return fetchWards(_that);case FetchAreas() when fetchAreas != null:
return fetchAreas(_that);case FetchCustomerCategories() when fetchCustomerCategories != null:
return fetchCustomerCategories(_that);case AddNewCustomer() when addNewCustomer != null:
return addNewCustomer(_that);case UpdateProfileCustomer() when updateProfileCustomer != null:
return updateProfileCustomer(_that);case GetDetailCustomer() when getDetailCustomer != null:
return getDetailCustomer(_that);case ResetSearch() when resetSearch != null:
return resetSearch(_that);case CheckEmailPhone() when checkEmailPhone != null:
return checkEmailPhone(_that);case ResetEmailPhoneStatus() when resetEmailPhoneStatus != null:
return resetEmailPhoneStatus(_that);case SearchCustomerByPhone() when searchCustomerByPhone != null:
return searchCustomerByPhone(_that);case ResetCustomerDetail() when resetCustomerDetail != null:
return resetCustomerDetail(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( FetchSchools value)  fetchSchools,required TResult Function( FetchProvinces value)  fetchProvinces,required TResult Function( FetchWards value)  fetchWards,required TResult Function( FetchAreas value)  fetchAreas,required TResult Function( FetchCustomerCategories value)  fetchCustomerCategories,required TResult Function( AddNewCustomer value)  addNewCustomer,required TResult Function( UpdateProfileCustomer value)  updateProfileCustomer,required TResult Function( GetDetailCustomer value)  getDetailCustomer,required TResult Function( ResetSearch value)  resetSearch,required TResult Function( CheckEmailPhone value)  checkEmailPhone,required TResult Function( ResetEmailPhoneStatus value)  resetEmailPhoneStatus,required TResult Function( SearchCustomerByPhone value)  searchCustomerByPhone,required TResult Function( ResetCustomerDetail value)  resetCustomerDetail,}){
final _that = this;
switch (_that) {
case FetchSchools():
return fetchSchools(_that);case FetchProvinces():
return fetchProvinces(_that);case FetchWards():
return fetchWards(_that);case FetchAreas():
return fetchAreas(_that);case FetchCustomerCategories():
return fetchCustomerCategories(_that);case AddNewCustomer():
return addNewCustomer(_that);case UpdateProfileCustomer():
return updateProfileCustomer(_that);case GetDetailCustomer():
return getDetailCustomer(_that);case ResetSearch():
return resetSearch(_that);case CheckEmailPhone():
return checkEmailPhone(_that);case ResetEmailPhoneStatus():
return resetEmailPhoneStatus(_that);case SearchCustomerByPhone():
return searchCustomerByPhone(_that);case ResetCustomerDetail():
return resetCustomerDetail(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( FetchSchools value)?  fetchSchools,TResult? Function( FetchProvinces value)?  fetchProvinces,TResult? Function( FetchWards value)?  fetchWards,TResult? Function( FetchAreas value)?  fetchAreas,TResult? Function( FetchCustomerCategories value)?  fetchCustomerCategories,TResult? Function( AddNewCustomer value)?  addNewCustomer,TResult? Function( UpdateProfileCustomer value)?  updateProfileCustomer,TResult? Function( GetDetailCustomer value)?  getDetailCustomer,TResult? Function( ResetSearch value)?  resetSearch,TResult? Function( CheckEmailPhone value)?  checkEmailPhone,TResult? Function( ResetEmailPhoneStatus value)?  resetEmailPhoneStatus,TResult? Function( SearchCustomerByPhone value)?  searchCustomerByPhone,TResult? Function( ResetCustomerDetail value)?  resetCustomerDetail,}){
final _that = this;
switch (_that) {
case FetchSchools() when fetchSchools != null:
return fetchSchools(_that);case FetchProvinces() when fetchProvinces != null:
return fetchProvinces(_that);case FetchWards() when fetchWards != null:
return fetchWards(_that);case FetchAreas() when fetchAreas != null:
return fetchAreas(_that);case FetchCustomerCategories() when fetchCustomerCategories != null:
return fetchCustomerCategories(_that);case AddNewCustomer() when addNewCustomer != null:
return addNewCustomer(_that);case UpdateProfileCustomer() when updateProfileCustomer != null:
return updateProfileCustomer(_that);case GetDetailCustomer() when getDetailCustomer != null:
return getDetailCustomer(_that);case ResetSearch() when resetSearch != null:
return resetSearch(_that);case CheckEmailPhone() when checkEmailPhone != null:
return checkEmailPhone(_that);case ResetEmailPhoneStatus() when resetEmailPhoneStatus != null:
return resetEmailPhoneStatus(_that);case SearchCustomerByPhone() when searchCustomerByPhone != null:
return searchCustomerByPhone(_that);case ResetCustomerDetail() when resetCustomerDetail != null:
return resetCustomerDetail(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int limit,  int page)?  fetchSchools,TResult Function()?  fetchProvinces,TResult Function( int provinceId)?  fetchWards,TResult Function( int limit,  int page)?  fetchAreas,TResult Function()?  fetchCustomerCategories,TResult Function( String fullname,  String birthday,  int gender,  String phone,  String email,  List<int> customerCategories,  String unitCode,  int wardId,  int provinceId,  int areaId,  int schoolId,  String position,  String notes,  String customerRequirements,  File? avatar)?  addNewCustomer,TResult Function( int id,  String fullname,  String birthday,  int gender,  String phone,  String email,  String customerTypeChange,  List<int> customerCategories,  int wardId,  int provinceId,  int schoolId,  int areaId,  String position,  String unitCode,  String notes,  String customerRequirements,  File? avatar,  String? oldAvatar)?  updateProfileCustomer,TResult Function( int id)?  getDetailCustomer,TResult Function()?  resetSearch,TResult Function( String? email,  String? phone,  String type)?  checkEmailPhone,TResult Function()?  resetEmailPhoneStatus,TResult Function( String phone)?  searchCustomerByPhone,TResult Function()?  resetCustomerDetail,required TResult orElse(),}) {final _that = this;
switch (_that) {
case FetchSchools() when fetchSchools != null:
return fetchSchools(_that.limit,_that.page);case FetchProvinces() when fetchProvinces != null:
return fetchProvinces();case FetchWards() when fetchWards != null:
return fetchWards(_that.provinceId);case FetchAreas() when fetchAreas != null:
return fetchAreas(_that.limit,_that.page);case FetchCustomerCategories() when fetchCustomerCategories != null:
return fetchCustomerCategories();case AddNewCustomer() when addNewCustomer != null:
return addNewCustomer(_that.fullname,_that.birthday,_that.gender,_that.phone,_that.email,_that.customerCategories,_that.unitCode,_that.wardId,_that.provinceId,_that.areaId,_that.schoolId,_that.position,_that.notes,_that.customerRequirements,_that.avatar);case UpdateProfileCustomer() when updateProfileCustomer != null:
return updateProfileCustomer(_that.id,_that.fullname,_that.birthday,_that.gender,_that.phone,_that.email,_that.customerTypeChange,_that.customerCategories,_that.wardId,_that.provinceId,_that.schoolId,_that.areaId,_that.position,_that.unitCode,_that.notes,_that.customerRequirements,_that.avatar,_that.oldAvatar);case GetDetailCustomer() when getDetailCustomer != null:
return getDetailCustomer(_that.id);case ResetSearch() when resetSearch != null:
return resetSearch();case CheckEmailPhone() when checkEmailPhone != null:
return checkEmailPhone(_that.email,_that.phone,_that.type);case ResetEmailPhoneStatus() when resetEmailPhoneStatus != null:
return resetEmailPhoneStatus();case SearchCustomerByPhone() when searchCustomerByPhone != null:
return searchCustomerByPhone(_that.phone);case ResetCustomerDetail() when resetCustomerDetail != null:
return resetCustomerDetail();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int limit,  int page)  fetchSchools,required TResult Function()  fetchProvinces,required TResult Function( int provinceId)  fetchWards,required TResult Function( int limit,  int page)  fetchAreas,required TResult Function()  fetchCustomerCategories,required TResult Function( String fullname,  String birthday,  int gender,  String phone,  String email,  List<int> customerCategories,  String unitCode,  int wardId,  int provinceId,  int areaId,  int schoolId,  String position,  String notes,  String customerRequirements,  File? avatar)  addNewCustomer,required TResult Function( int id,  String fullname,  String birthday,  int gender,  String phone,  String email,  String customerTypeChange,  List<int> customerCategories,  int wardId,  int provinceId,  int schoolId,  int areaId,  String position,  String unitCode,  String notes,  String customerRequirements,  File? avatar,  String? oldAvatar)  updateProfileCustomer,required TResult Function( int id)  getDetailCustomer,required TResult Function()  resetSearch,required TResult Function( String? email,  String? phone,  String type)  checkEmailPhone,required TResult Function()  resetEmailPhoneStatus,required TResult Function( String phone)  searchCustomerByPhone,required TResult Function()  resetCustomerDetail,}) {final _that = this;
switch (_that) {
case FetchSchools():
return fetchSchools(_that.limit,_that.page);case FetchProvinces():
return fetchProvinces();case FetchWards():
return fetchWards(_that.provinceId);case FetchAreas():
return fetchAreas(_that.limit,_that.page);case FetchCustomerCategories():
return fetchCustomerCategories();case AddNewCustomer():
return addNewCustomer(_that.fullname,_that.birthday,_that.gender,_that.phone,_that.email,_that.customerCategories,_that.unitCode,_that.wardId,_that.provinceId,_that.areaId,_that.schoolId,_that.position,_that.notes,_that.customerRequirements,_that.avatar);case UpdateProfileCustomer():
return updateProfileCustomer(_that.id,_that.fullname,_that.birthday,_that.gender,_that.phone,_that.email,_that.customerTypeChange,_that.customerCategories,_that.wardId,_that.provinceId,_that.schoolId,_that.areaId,_that.position,_that.unitCode,_that.notes,_that.customerRequirements,_that.avatar,_that.oldAvatar);case GetDetailCustomer():
return getDetailCustomer(_that.id);case ResetSearch():
return resetSearch();case CheckEmailPhone():
return checkEmailPhone(_that.email,_that.phone,_that.type);case ResetEmailPhoneStatus():
return resetEmailPhoneStatus();case SearchCustomerByPhone():
return searchCustomerByPhone(_that.phone);case ResetCustomerDetail():
return resetCustomerDetail();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int limit,  int page)?  fetchSchools,TResult? Function()?  fetchProvinces,TResult? Function( int provinceId)?  fetchWards,TResult? Function( int limit,  int page)?  fetchAreas,TResult? Function()?  fetchCustomerCategories,TResult? Function( String fullname,  String birthday,  int gender,  String phone,  String email,  List<int> customerCategories,  String unitCode,  int wardId,  int provinceId,  int areaId,  int schoolId,  String position,  String notes,  String customerRequirements,  File? avatar)?  addNewCustomer,TResult? Function( int id,  String fullname,  String birthday,  int gender,  String phone,  String email,  String customerTypeChange,  List<int> customerCategories,  int wardId,  int provinceId,  int schoolId,  int areaId,  String position,  String unitCode,  String notes,  String customerRequirements,  File? avatar,  String? oldAvatar)?  updateProfileCustomer,TResult? Function( int id)?  getDetailCustomer,TResult? Function()?  resetSearch,TResult? Function( String? email,  String? phone,  String type)?  checkEmailPhone,TResult? Function()?  resetEmailPhoneStatus,TResult? Function( String phone)?  searchCustomerByPhone,TResult? Function()?  resetCustomerDetail,}) {final _that = this;
switch (_that) {
case FetchSchools() when fetchSchools != null:
return fetchSchools(_that.limit,_that.page);case FetchProvinces() when fetchProvinces != null:
return fetchProvinces();case FetchWards() when fetchWards != null:
return fetchWards(_that.provinceId);case FetchAreas() when fetchAreas != null:
return fetchAreas(_that.limit,_that.page);case FetchCustomerCategories() when fetchCustomerCategories != null:
return fetchCustomerCategories();case AddNewCustomer() when addNewCustomer != null:
return addNewCustomer(_that.fullname,_that.birthday,_that.gender,_that.phone,_that.email,_that.customerCategories,_that.unitCode,_that.wardId,_that.provinceId,_that.areaId,_that.schoolId,_that.position,_that.notes,_that.customerRequirements,_that.avatar);case UpdateProfileCustomer() when updateProfileCustomer != null:
return updateProfileCustomer(_that.id,_that.fullname,_that.birthday,_that.gender,_that.phone,_that.email,_that.customerTypeChange,_that.customerCategories,_that.wardId,_that.provinceId,_that.schoolId,_that.areaId,_that.position,_that.unitCode,_that.notes,_that.customerRequirements,_that.avatar,_that.oldAvatar);case GetDetailCustomer() when getDetailCustomer != null:
return getDetailCustomer(_that.id);case ResetSearch() when resetSearch != null:
return resetSearch();case CheckEmailPhone() when checkEmailPhone != null:
return checkEmailPhone(_that.email,_that.phone,_that.type);case ResetEmailPhoneStatus() when resetEmailPhoneStatus != null:
return resetEmailPhoneStatus();case SearchCustomerByPhone() when searchCustomerByPhone != null:
return searchCustomerByPhone(_that.phone);case ResetCustomerDetail() when resetCustomerDetail != null:
return resetCustomerDetail();case _:
  return null;

}
}

}

/// @nodoc


class FetchSchools implements CustomerEvent {
  const FetchSchools({required this.limit, required this.page});
  

 final  int limit;
 final  int page;

/// Create a copy of CustomerEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FetchSchoolsCopyWith<FetchSchools> get copyWith => _$FetchSchoolsCopyWithImpl<FetchSchools>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FetchSchools&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.page, page) || other.page == page));
}


@override
int get hashCode => Object.hash(runtimeType,limit,page);

@override
String toString() {
  return 'CustomerEvent.fetchSchools(limit: $limit, page: $page)';
}


}

/// @nodoc
abstract mixin class $FetchSchoolsCopyWith<$Res> implements $CustomerEventCopyWith<$Res> {
  factory $FetchSchoolsCopyWith(FetchSchools value, $Res Function(FetchSchools) _then) = _$FetchSchoolsCopyWithImpl;
@useResult
$Res call({
 int limit, int page
});




}
/// @nodoc
class _$FetchSchoolsCopyWithImpl<$Res>
    implements $FetchSchoolsCopyWith<$Res> {
  _$FetchSchoolsCopyWithImpl(this._self, this._then);

  final FetchSchools _self;
  final $Res Function(FetchSchools) _then;

/// Create a copy of CustomerEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? limit = null,Object? page = null,}) {
  return _then(FetchSchools(
limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class FetchProvinces implements CustomerEvent {
  const FetchProvinces();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FetchProvinces);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CustomerEvent.fetchProvinces()';
}


}




/// @nodoc


class FetchWards implements CustomerEvent {
  const FetchWards({required this.provinceId});
  

 final  int provinceId;

/// Create a copy of CustomerEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FetchWardsCopyWith<FetchWards> get copyWith => _$FetchWardsCopyWithImpl<FetchWards>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FetchWards&&(identical(other.provinceId, provinceId) || other.provinceId == provinceId));
}


@override
int get hashCode => Object.hash(runtimeType,provinceId);

@override
String toString() {
  return 'CustomerEvent.fetchWards(provinceId: $provinceId)';
}


}

/// @nodoc
abstract mixin class $FetchWardsCopyWith<$Res> implements $CustomerEventCopyWith<$Res> {
  factory $FetchWardsCopyWith(FetchWards value, $Res Function(FetchWards) _then) = _$FetchWardsCopyWithImpl;
@useResult
$Res call({
 int provinceId
});




}
/// @nodoc
class _$FetchWardsCopyWithImpl<$Res>
    implements $FetchWardsCopyWith<$Res> {
  _$FetchWardsCopyWithImpl(this._self, this._then);

  final FetchWards _self;
  final $Res Function(FetchWards) _then;

/// Create a copy of CustomerEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? provinceId = null,}) {
  return _then(FetchWards(
provinceId: null == provinceId ? _self.provinceId : provinceId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class FetchAreas implements CustomerEvent {
  const FetchAreas({required this.limit, required this.page});
  

 final  int limit;
 final  int page;

/// Create a copy of CustomerEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FetchAreasCopyWith<FetchAreas> get copyWith => _$FetchAreasCopyWithImpl<FetchAreas>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FetchAreas&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.page, page) || other.page == page));
}


@override
int get hashCode => Object.hash(runtimeType,limit,page);

@override
String toString() {
  return 'CustomerEvent.fetchAreas(limit: $limit, page: $page)';
}


}

/// @nodoc
abstract mixin class $FetchAreasCopyWith<$Res> implements $CustomerEventCopyWith<$Res> {
  factory $FetchAreasCopyWith(FetchAreas value, $Res Function(FetchAreas) _then) = _$FetchAreasCopyWithImpl;
@useResult
$Res call({
 int limit, int page
});




}
/// @nodoc
class _$FetchAreasCopyWithImpl<$Res>
    implements $FetchAreasCopyWith<$Res> {
  _$FetchAreasCopyWithImpl(this._self, this._then);

  final FetchAreas _self;
  final $Res Function(FetchAreas) _then;

/// Create a copy of CustomerEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? limit = null,Object? page = null,}) {
  return _then(FetchAreas(
limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class FetchCustomerCategories implements CustomerEvent {
  const FetchCustomerCategories();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FetchCustomerCategories);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CustomerEvent.fetchCustomerCategories()';
}


}




/// @nodoc


class AddNewCustomer implements CustomerEvent {
  const AddNewCustomer({required this.fullname, required this.birthday, required this.gender, required this.phone, required this.email, required final  List<int> customerCategories, required this.unitCode, required this.wardId, required this.provinceId, required this.areaId, required this.schoolId, required this.position, required this.notes, required this.customerRequirements, required this.avatar}): _customerCategories = customerCategories;
  

 final  String fullname;
 final  String birthday;
 final  int gender;
 final  String phone;
 final  String email;
 final  List<int> _customerCategories;
 List<int> get customerCategories {
  if (_customerCategories is EqualUnmodifiableListView) return _customerCategories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_customerCategories);
}

 final  String unitCode;
 final  int wardId;
 final  int provinceId;
 final  int areaId;
 final  int schoolId;
 final  String position;
 final  String notes;
 final  String customerRequirements;
 final  File? avatar;

/// Create a copy of CustomerEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddNewCustomerCopyWith<AddNewCustomer> get copyWith => _$AddNewCustomerCopyWithImpl<AddNewCustomer>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddNewCustomer&&(identical(other.fullname, fullname) || other.fullname == fullname)&&(identical(other.birthday, birthday) || other.birthday == birthday)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&const DeepCollectionEquality().equals(other._customerCategories, _customerCategories)&&(identical(other.unitCode, unitCode) || other.unitCode == unitCode)&&(identical(other.wardId, wardId) || other.wardId == wardId)&&(identical(other.provinceId, provinceId) || other.provinceId == provinceId)&&(identical(other.areaId, areaId) || other.areaId == areaId)&&(identical(other.schoolId, schoolId) || other.schoolId == schoolId)&&(identical(other.position, position) || other.position == position)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.customerRequirements, customerRequirements) || other.customerRequirements == customerRequirements)&&(identical(other.avatar, avatar) || other.avatar == avatar));
}


@override
int get hashCode => Object.hash(runtimeType,fullname,birthday,gender,phone,email,const DeepCollectionEquality().hash(_customerCategories),unitCode,wardId,provinceId,areaId,schoolId,position,notes,customerRequirements,avatar);

@override
String toString() {
  return 'CustomerEvent.addNewCustomer(fullname: $fullname, birthday: $birthday, gender: $gender, phone: $phone, email: $email, customerCategories: $customerCategories, unitCode: $unitCode, wardId: $wardId, provinceId: $provinceId, areaId: $areaId, schoolId: $schoolId, position: $position, notes: $notes, customerRequirements: $customerRequirements, avatar: $avatar)';
}


}

/// @nodoc
abstract mixin class $AddNewCustomerCopyWith<$Res> implements $CustomerEventCopyWith<$Res> {
  factory $AddNewCustomerCopyWith(AddNewCustomer value, $Res Function(AddNewCustomer) _then) = _$AddNewCustomerCopyWithImpl;
@useResult
$Res call({
 String fullname, String birthday, int gender, String phone, String email, List<int> customerCategories, String unitCode, int wardId, int provinceId, int areaId, int schoolId, String position, String notes, String customerRequirements, File? avatar
});




}
/// @nodoc
class _$AddNewCustomerCopyWithImpl<$Res>
    implements $AddNewCustomerCopyWith<$Res> {
  _$AddNewCustomerCopyWithImpl(this._self, this._then);

  final AddNewCustomer _self;
  final $Res Function(AddNewCustomer) _then;

/// Create a copy of CustomerEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? fullname = null,Object? birthday = null,Object? gender = null,Object? phone = null,Object? email = null,Object? customerCategories = null,Object? unitCode = null,Object? wardId = null,Object? provinceId = null,Object? areaId = null,Object? schoolId = null,Object? position = null,Object? notes = null,Object? customerRequirements = null,Object? avatar = freezed,}) {
  return _then(AddNewCustomer(
fullname: null == fullname ? _self.fullname : fullname // ignore: cast_nullable_to_non_nullable
as String,birthday: null == birthday ? _self.birthday : birthday // ignore: cast_nullable_to_non_nullable
as String,gender: null == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as int,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,customerCategories: null == customerCategories ? _self._customerCategories : customerCategories // ignore: cast_nullable_to_non_nullable
as List<int>,unitCode: null == unitCode ? _self.unitCode : unitCode // ignore: cast_nullable_to_non_nullable
as String,wardId: null == wardId ? _self.wardId : wardId // ignore: cast_nullable_to_non_nullable
as int,provinceId: null == provinceId ? _self.provinceId : provinceId // ignore: cast_nullable_to_non_nullable
as int,areaId: null == areaId ? _self.areaId : areaId // ignore: cast_nullable_to_non_nullable
as int,schoolId: null == schoolId ? _self.schoolId : schoolId // ignore: cast_nullable_to_non_nullable
as int,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,customerRequirements: null == customerRequirements ? _self.customerRequirements : customerRequirements // ignore: cast_nullable_to_non_nullable
as String,avatar: freezed == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as File?,
  ));
}


}

/// @nodoc


class UpdateProfileCustomer implements CustomerEvent {
  const UpdateProfileCustomer({required this.id, required this.fullname, required this.birthday, required this.gender, required this.phone, required this.email, required this.customerTypeChange, required final  List<int> customerCategories, required this.wardId, required this.provinceId, required this.schoolId, required this.areaId, required this.position, required this.unitCode, required this.notes, required this.customerRequirements, this.avatar, this.oldAvatar}): _customerCategories = customerCategories;
  

 final  int id;
 final  String fullname;
 final  String birthday;
 final  int gender;
 final  String phone;
 final  String email;
 final  String customerTypeChange;
 final  List<int> _customerCategories;
 List<int> get customerCategories {
  if (_customerCategories is EqualUnmodifiableListView) return _customerCategories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_customerCategories);
}

 final  int wardId;
 final  int provinceId;
 final  int schoolId;
 final  int areaId;
 final  String position;
 final  String unitCode;
 final  String notes;
 final  String customerRequirements;
 final  File? avatar;
 final  String? oldAvatar;

/// Create a copy of CustomerEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateProfileCustomerCopyWith<UpdateProfileCustomer> get copyWith => _$UpdateProfileCustomerCopyWithImpl<UpdateProfileCustomer>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateProfileCustomer&&(identical(other.id, id) || other.id == id)&&(identical(other.fullname, fullname) || other.fullname == fullname)&&(identical(other.birthday, birthday) || other.birthday == birthday)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&(identical(other.customerTypeChange, customerTypeChange) || other.customerTypeChange == customerTypeChange)&&const DeepCollectionEquality().equals(other._customerCategories, _customerCategories)&&(identical(other.wardId, wardId) || other.wardId == wardId)&&(identical(other.provinceId, provinceId) || other.provinceId == provinceId)&&(identical(other.schoolId, schoolId) || other.schoolId == schoolId)&&(identical(other.areaId, areaId) || other.areaId == areaId)&&(identical(other.position, position) || other.position == position)&&(identical(other.unitCode, unitCode) || other.unitCode == unitCode)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.customerRequirements, customerRequirements) || other.customerRequirements == customerRequirements)&&(identical(other.avatar, avatar) || other.avatar == avatar)&&(identical(other.oldAvatar, oldAvatar) || other.oldAvatar == oldAvatar));
}


@override
int get hashCode => Object.hash(runtimeType,id,fullname,birthday,gender,phone,email,customerTypeChange,const DeepCollectionEquality().hash(_customerCategories),wardId,provinceId,schoolId,areaId,position,unitCode,notes,customerRequirements,avatar,oldAvatar);

@override
String toString() {
  return 'CustomerEvent.updateProfileCustomer(id: $id, fullname: $fullname, birthday: $birthday, gender: $gender, phone: $phone, email: $email, customerTypeChange: $customerTypeChange, customerCategories: $customerCategories, wardId: $wardId, provinceId: $provinceId, schoolId: $schoolId, areaId: $areaId, position: $position, unitCode: $unitCode, notes: $notes, customerRequirements: $customerRequirements, avatar: $avatar, oldAvatar: $oldAvatar)';
}


}

/// @nodoc
abstract mixin class $UpdateProfileCustomerCopyWith<$Res> implements $CustomerEventCopyWith<$Res> {
  factory $UpdateProfileCustomerCopyWith(UpdateProfileCustomer value, $Res Function(UpdateProfileCustomer) _then) = _$UpdateProfileCustomerCopyWithImpl;
@useResult
$Res call({
 int id, String fullname, String birthday, int gender, String phone, String email, String customerTypeChange, List<int> customerCategories, int wardId, int provinceId, int schoolId, int areaId, String position, String unitCode, String notes, String customerRequirements, File? avatar, String? oldAvatar
});




}
/// @nodoc
class _$UpdateProfileCustomerCopyWithImpl<$Res>
    implements $UpdateProfileCustomerCopyWith<$Res> {
  _$UpdateProfileCustomerCopyWithImpl(this._self, this._then);

  final UpdateProfileCustomer _self;
  final $Res Function(UpdateProfileCustomer) _then;

/// Create a copy of CustomerEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? fullname = null,Object? birthday = null,Object? gender = null,Object? phone = null,Object? email = null,Object? customerTypeChange = null,Object? customerCategories = null,Object? wardId = null,Object? provinceId = null,Object? schoolId = null,Object? areaId = null,Object? position = null,Object? unitCode = null,Object? notes = null,Object? customerRequirements = null,Object? avatar = freezed,Object? oldAvatar = freezed,}) {
  return _then(UpdateProfileCustomer(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,fullname: null == fullname ? _self.fullname : fullname // ignore: cast_nullable_to_non_nullable
as String,birthday: null == birthday ? _self.birthday : birthday // ignore: cast_nullable_to_non_nullable
as String,gender: null == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as int,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,customerTypeChange: null == customerTypeChange ? _self.customerTypeChange : customerTypeChange // ignore: cast_nullable_to_non_nullable
as String,customerCategories: null == customerCategories ? _self._customerCategories : customerCategories // ignore: cast_nullable_to_non_nullable
as List<int>,wardId: null == wardId ? _self.wardId : wardId // ignore: cast_nullable_to_non_nullable
as int,provinceId: null == provinceId ? _self.provinceId : provinceId // ignore: cast_nullable_to_non_nullable
as int,schoolId: null == schoolId ? _self.schoolId : schoolId // ignore: cast_nullable_to_non_nullable
as int,areaId: null == areaId ? _self.areaId : areaId // ignore: cast_nullable_to_non_nullable
as int,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as String,unitCode: null == unitCode ? _self.unitCode : unitCode // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,customerRequirements: null == customerRequirements ? _self.customerRequirements : customerRequirements // ignore: cast_nullable_to_non_nullable
as String,avatar: freezed == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as File?,oldAvatar: freezed == oldAvatar ? _self.oldAvatar : oldAvatar // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class GetDetailCustomer implements CustomerEvent {
  const GetDetailCustomer({required this.id});
  

 final  int id;

/// Create a copy of CustomerEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetDetailCustomerCopyWith<GetDetailCustomer> get copyWith => _$GetDetailCustomerCopyWithImpl<GetDetailCustomer>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetDetailCustomer&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'CustomerEvent.getDetailCustomer(id: $id)';
}


}

/// @nodoc
abstract mixin class $GetDetailCustomerCopyWith<$Res> implements $CustomerEventCopyWith<$Res> {
  factory $GetDetailCustomerCopyWith(GetDetailCustomer value, $Res Function(GetDetailCustomer) _then) = _$GetDetailCustomerCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$GetDetailCustomerCopyWithImpl<$Res>
    implements $GetDetailCustomerCopyWith<$Res> {
  _$GetDetailCustomerCopyWithImpl(this._self, this._then);

  final GetDetailCustomer _self;
  final $Res Function(GetDetailCustomer) _then;

/// Create a copy of CustomerEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(GetDetailCustomer(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class ResetSearch implements CustomerEvent {
  const ResetSearch();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResetSearch);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CustomerEvent.resetSearch()';
}


}




/// @nodoc


class CheckEmailPhone implements CustomerEvent {
  const CheckEmailPhone({required this.email, required this.phone, required this.type});
  

 final  String? email;
 final  String? phone;
 final  String type;

/// Create a copy of CustomerEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckEmailPhoneCopyWith<CheckEmailPhone> get copyWith => _$CheckEmailPhoneCopyWithImpl<CheckEmailPhone>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckEmailPhone&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.type, type) || other.type == type));
}


@override
int get hashCode => Object.hash(runtimeType,email,phone,type);

@override
String toString() {
  return 'CustomerEvent.checkEmailPhone(email: $email, phone: $phone, type: $type)';
}


}

/// @nodoc
abstract mixin class $CheckEmailPhoneCopyWith<$Res> implements $CustomerEventCopyWith<$Res> {
  factory $CheckEmailPhoneCopyWith(CheckEmailPhone value, $Res Function(CheckEmailPhone) _then) = _$CheckEmailPhoneCopyWithImpl;
@useResult
$Res call({
 String? email, String? phone, String type
});




}
/// @nodoc
class _$CheckEmailPhoneCopyWithImpl<$Res>
    implements $CheckEmailPhoneCopyWith<$Res> {
  _$CheckEmailPhoneCopyWithImpl(this._self, this._then);

  final CheckEmailPhone _self;
  final $Res Function(CheckEmailPhone) _then;

/// Create a copy of CustomerEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = freezed,Object? phone = freezed,Object? type = null,}) {
  return _then(CheckEmailPhone(
email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ResetEmailPhoneStatus implements CustomerEvent {
  const ResetEmailPhoneStatus();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResetEmailPhoneStatus);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CustomerEvent.resetEmailPhoneStatus()';
}


}




/// @nodoc


class SearchCustomerByPhone implements CustomerEvent {
  const SearchCustomerByPhone({required this.phone});
  

 final  String phone;

/// Create a copy of CustomerEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchCustomerByPhoneCopyWith<SearchCustomerByPhone> get copyWith => _$SearchCustomerByPhoneCopyWithImpl<SearchCustomerByPhone>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchCustomerByPhone&&(identical(other.phone, phone) || other.phone == phone));
}


@override
int get hashCode => Object.hash(runtimeType,phone);

@override
String toString() {
  return 'CustomerEvent.searchCustomerByPhone(phone: $phone)';
}


}

/// @nodoc
abstract mixin class $SearchCustomerByPhoneCopyWith<$Res> implements $CustomerEventCopyWith<$Res> {
  factory $SearchCustomerByPhoneCopyWith(SearchCustomerByPhone value, $Res Function(SearchCustomerByPhone) _then) = _$SearchCustomerByPhoneCopyWithImpl;
@useResult
$Res call({
 String phone
});




}
/// @nodoc
class _$SearchCustomerByPhoneCopyWithImpl<$Res>
    implements $SearchCustomerByPhoneCopyWith<$Res> {
  _$SearchCustomerByPhoneCopyWithImpl(this._self, this._then);

  final SearchCustomerByPhone _self;
  final $Res Function(SearchCustomerByPhone) _then;

/// Create a copy of CustomerEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? phone = null,}) {
  return _then(SearchCustomerByPhone(
phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ResetCustomerDetail implements CustomerEvent {
  const ResetCustomerDetail();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResetCustomerDetail);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CustomerEvent.resetCustomerDetail()';
}


}




/// @nodoc
mixin _$CustomerState {

 bool get isLoading;// Reference data
 List<SchoolEntity> get schools; List<ProvinceEntity> get provinces; List<WardEntity> get wards; List<AreaEntity> get areas; List<CustomerCategoryEntity> get customerCategories;// Customers list (search / pagination)
 List<CustomerEntity> get customers; String? get searchQuery;// Selected / Detail customer
 CustomerEntity? get detailCustomer;// Add / Update status
 bool? get addCustomerSuccess; bool get updateCustomerSuccess; int? get idCustomer;// Check email/phone result
 EmailPhoneStatusEntity? get emailPhoneStatus;// Failure message
 Failure? get failure;
/// Create a copy of CustomerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomerStateCopyWith<CustomerState> get copyWith => _$CustomerStateCopyWithImpl<CustomerState>(this as CustomerState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other.schools, schools)&&const DeepCollectionEquality().equals(other.provinces, provinces)&&const DeepCollectionEquality().equals(other.wards, wards)&&const DeepCollectionEquality().equals(other.areas, areas)&&const DeepCollectionEquality().equals(other.customerCategories, customerCategories)&&const DeepCollectionEquality().equals(other.customers, customers)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.detailCustomer, detailCustomer) || other.detailCustomer == detailCustomer)&&(identical(other.addCustomerSuccess, addCustomerSuccess) || other.addCustomerSuccess == addCustomerSuccess)&&(identical(other.updateCustomerSuccess, updateCustomerSuccess) || other.updateCustomerSuccess == updateCustomerSuccess)&&(identical(other.idCustomer, idCustomer) || other.idCustomer == idCustomer)&&(identical(other.emailPhoneStatus, emailPhoneStatus) || other.emailPhoneStatus == emailPhoneStatus)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(schools),const DeepCollectionEquality().hash(provinces),const DeepCollectionEquality().hash(wards),const DeepCollectionEquality().hash(areas),const DeepCollectionEquality().hash(customerCategories),const DeepCollectionEquality().hash(customers),searchQuery,detailCustomer,addCustomerSuccess,updateCustomerSuccess,idCustomer,emailPhoneStatus,failure);

@override
String toString() {
  return 'CustomerState(isLoading: $isLoading, schools: $schools, provinces: $provinces, wards: $wards, areas: $areas, customerCategories: $customerCategories, customers: $customers, searchQuery: $searchQuery, detailCustomer: $detailCustomer, addCustomerSuccess: $addCustomerSuccess, updateCustomerSuccess: $updateCustomerSuccess, idCustomer: $idCustomer, emailPhoneStatus: $emailPhoneStatus, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $CustomerStateCopyWith<$Res>  {
  factory $CustomerStateCopyWith(CustomerState value, $Res Function(CustomerState) _then) = _$CustomerStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, List<SchoolEntity> schools, List<ProvinceEntity> provinces, List<WardEntity> wards, List<AreaEntity> areas, List<CustomerCategoryEntity> customerCategories, List<CustomerEntity> customers, String? searchQuery, CustomerEntity? detailCustomer, bool? addCustomerSuccess, bool updateCustomerSuccess, int? idCustomer, EmailPhoneStatusEntity? emailPhoneStatus, Failure? failure
});




}
/// @nodoc
class _$CustomerStateCopyWithImpl<$Res>
    implements $CustomerStateCopyWith<$Res> {
  _$CustomerStateCopyWithImpl(this._self, this._then);

  final CustomerState _self;
  final $Res Function(CustomerState) _then;

/// Create a copy of CustomerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? schools = null,Object? provinces = null,Object? wards = null,Object? areas = null,Object? customerCategories = null,Object? customers = null,Object? searchQuery = freezed,Object? detailCustomer = freezed,Object? addCustomerSuccess = freezed,Object? updateCustomerSuccess = null,Object? idCustomer = freezed,Object? emailPhoneStatus = freezed,Object? failure = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,schools: null == schools ? _self.schools : schools // ignore: cast_nullable_to_non_nullable
as List<SchoolEntity>,provinces: null == provinces ? _self.provinces : provinces // ignore: cast_nullable_to_non_nullable
as List<ProvinceEntity>,wards: null == wards ? _self.wards : wards // ignore: cast_nullable_to_non_nullable
as List<WardEntity>,areas: null == areas ? _self.areas : areas // ignore: cast_nullable_to_non_nullable
as List<AreaEntity>,customerCategories: null == customerCategories ? _self.customerCategories : customerCategories // ignore: cast_nullable_to_non_nullable
as List<CustomerCategoryEntity>,customers: null == customers ? _self.customers : customers // ignore: cast_nullable_to_non_nullable
as List<CustomerEntity>,searchQuery: freezed == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String?,detailCustomer: freezed == detailCustomer ? _self.detailCustomer : detailCustomer // ignore: cast_nullable_to_non_nullable
as CustomerEntity?,addCustomerSuccess: freezed == addCustomerSuccess ? _self.addCustomerSuccess : addCustomerSuccess // ignore: cast_nullable_to_non_nullable
as bool?,updateCustomerSuccess: null == updateCustomerSuccess ? _self.updateCustomerSuccess : updateCustomerSuccess // ignore: cast_nullable_to_non_nullable
as bool,idCustomer: freezed == idCustomer ? _self.idCustomer : idCustomer // ignore: cast_nullable_to_non_nullable
as int?,emailPhoneStatus: freezed == emailPhoneStatus ? _self.emailPhoneStatus : emailPhoneStatus // ignore: cast_nullable_to_non_nullable
as EmailPhoneStatusEntity?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

}


/// Adds pattern-matching-related methods to [CustomerState].
extension CustomerStatePatterns on CustomerState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomerState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomerState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomerState value)  $default,){
final _that = this;
switch (_that) {
case _CustomerState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomerState value)?  $default,){
final _that = this;
switch (_that) {
case _CustomerState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  List<SchoolEntity> schools,  List<ProvinceEntity> provinces,  List<WardEntity> wards,  List<AreaEntity> areas,  List<CustomerCategoryEntity> customerCategories,  List<CustomerEntity> customers,  String? searchQuery,  CustomerEntity? detailCustomer,  bool? addCustomerSuccess,  bool updateCustomerSuccess,  int? idCustomer,  EmailPhoneStatusEntity? emailPhoneStatus,  Failure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomerState() when $default != null:
return $default(_that.isLoading,_that.schools,_that.provinces,_that.wards,_that.areas,_that.customerCategories,_that.customers,_that.searchQuery,_that.detailCustomer,_that.addCustomerSuccess,_that.updateCustomerSuccess,_that.idCustomer,_that.emailPhoneStatus,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  List<SchoolEntity> schools,  List<ProvinceEntity> provinces,  List<WardEntity> wards,  List<AreaEntity> areas,  List<CustomerCategoryEntity> customerCategories,  List<CustomerEntity> customers,  String? searchQuery,  CustomerEntity? detailCustomer,  bool? addCustomerSuccess,  bool updateCustomerSuccess,  int? idCustomer,  EmailPhoneStatusEntity? emailPhoneStatus,  Failure? failure)  $default,) {final _that = this;
switch (_that) {
case _CustomerState():
return $default(_that.isLoading,_that.schools,_that.provinces,_that.wards,_that.areas,_that.customerCategories,_that.customers,_that.searchQuery,_that.detailCustomer,_that.addCustomerSuccess,_that.updateCustomerSuccess,_that.idCustomer,_that.emailPhoneStatus,_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  List<SchoolEntity> schools,  List<ProvinceEntity> provinces,  List<WardEntity> wards,  List<AreaEntity> areas,  List<CustomerCategoryEntity> customerCategories,  List<CustomerEntity> customers,  String? searchQuery,  CustomerEntity? detailCustomer,  bool? addCustomerSuccess,  bool updateCustomerSuccess,  int? idCustomer,  EmailPhoneStatusEntity? emailPhoneStatus,  Failure? failure)?  $default,) {final _that = this;
switch (_that) {
case _CustomerState() when $default != null:
return $default(_that.isLoading,_that.schools,_that.provinces,_that.wards,_that.areas,_that.customerCategories,_that.customers,_that.searchQuery,_that.detailCustomer,_that.addCustomerSuccess,_that.updateCustomerSuccess,_that.idCustomer,_that.emailPhoneStatus,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _CustomerState implements CustomerState {
  const _CustomerState({this.isLoading = false, final  List<SchoolEntity> schools = const [], final  List<ProvinceEntity> provinces = const [], final  List<WardEntity> wards = const [], final  List<AreaEntity> areas = const [], final  List<CustomerCategoryEntity> customerCategories = const [], final  List<CustomerEntity> customers = const [], this.searchQuery, this.detailCustomer, this.addCustomerSuccess, this.updateCustomerSuccess = false, this.idCustomer, this.emailPhoneStatus, this.failure}): _schools = schools,_provinces = provinces,_wards = wards,_areas = areas,_customerCategories = customerCategories,_customers = customers;
  

@override@JsonKey() final  bool isLoading;
// Reference data
 final  List<SchoolEntity> _schools;
// Reference data
@override@JsonKey() List<SchoolEntity> get schools {
  if (_schools is EqualUnmodifiableListView) return _schools;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_schools);
}

 final  List<ProvinceEntity> _provinces;
@override@JsonKey() List<ProvinceEntity> get provinces {
  if (_provinces is EqualUnmodifiableListView) return _provinces;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_provinces);
}

 final  List<WardEntity> _wards;
@override@JsonKey() List<WardEntity> get wards {
  if (_wards is EqualUnmodifiableListView) return _wards;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_wards);
}

 final  List<AreaEntity> _areas;
@override@JsonKey() List<AreaEntity> get areas {
  if (_areas is EqualUnmodifiableListView) return _areas;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_areas);
}

 final  List<CustomerCategoryEntity> _customerCategories;
@override@JsonKey() List<CustomerCategoryEntity> get customerCategories {
  if (_customerCategories is EqualUnmodifiableListView) return _customerCategories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_customerCategories);
}

// Customers list (search / pagination)
 final  List<CustomerEntity> _customers;
// Customers list (search / pagination)
@override@JsonKey() List<CustomerEntity> get customers {
  if (_customers is EqualUnmodifiableListView) return _customers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_customers);
}

@override final  String? searchQuery;
// Selected / Detail customer
@override final  CustomerEntity? detailCustomer;
// Add / Update status
@override final  bool? addCustomerSuccess;
@override@JsonKey() final  bool updateCustomerSuccess;
@override final  int? idCustomer;
// Check email/phone result
@override final  EmailPhoneStatusEntity? emailPhoneStatus;
// Failure message
@override final  Failure? failure;

/// Create a copy of CustomerState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomerStateCopyWith<_CustomerState> get copyWith => __$CustomerStateCopyWithImpl<_CustomerState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomerState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other._schools, _schools)&&const DeepCollectionEquality().equals(other._provinces, _provinces)&&const DeepCollectionEquality().equals(other._wards, _wards)&&const DeepCollectionEquality().equals(other._areas, _areas)&&const DeepCollectionEquality().equals(other._customerCategories, _customerCategories)&&const DeepCollectionEquality().equals(other._customers, _customers)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.detailCustomer, detailCustomer) || other.detailCustomer == detailCustomer)&&(identical(other.addCustomerSuccess, addCustomerSuccess) || other.addCustomerSuccess == addCustomerSuccess)&&(identical(other.updateCustomerSuccess, updateCustomerSuccess) || other.updateCustomerSuccess == updateCustomerSuccess)&&(identical(other.idCustomer, idCustomer) || other.idCustomer == idCustomer)&&(identical(other.emailPhoneStatus, emailPhoneStatus) || other.emailPhoneStatus == emailPhoneStatus)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(_schools),const DeepCollectionEquality().hash(_provinces),const DeepCollectionEquality().hash(_wards),const DeepCollectionEquality().hash(_areas),const DeepCollectionEquality().hash(_customerCategories),const DeepCollectionEquality().hash(_customers),searchQuery,detailCustomer,addCustomerSuccess,updateCustomerSuccess,idCustomer,emailPhoneStatus,failure);

@override
String toString() {
  return 'CustomerState(isLoading: $isLoading, schools: $schools, provinces: $provinces, wards: $wards, areas: $areas, customerCategories: $customerCategories, customers: $customers, searchQuery: $searchQuery, detailCustomer: $detailCustomer, addCustomerSuccess: $addCustomerSuccess, updateCustomerSuccess: $updateCustomerSuccess, idCustomer: $idCustomer, emailPhoneStatus: $emailPhoneStatus, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$CustomerStateCopyWith<$Res> implements $CustomerStateCopyWith<$Res> {
  factory _$CustomerStateCopyWith(_CustomerState value, $Res Function(_CustomerState) _then) = __$CustomerStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, List<SchoolEntity> schools, List<ProvinceEntity> provinces, List<WardEntity> wards, List<AreaEntity> areas, List<CustomerCategoryEntity> customerCategories, List<CustomerEntity> customers, String? searchQuery, CustomerEntity? detailCustomer, bool? addCustomerSuccess, bool updateCustomerSuccess, int? idCustomer, EmailPhoneStatusEntity? emailPhoneStatus, Failure? failure
});




}
/// @nodoc
class __$CustomerStateCopyWithImpl<$Res>
    implements _$CustomerStateCopyWith<$Res> {
  __$CustomerStateCopyWithImpl(this._self, this._then);

  final _CustomerState _self;
  final $Res Function(_CustomerState) _then;

/// Create a copy of CustomerState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? schools = null,Object? provinces = null,Object? wards = null,Object? areas = null,Object? customerCategories = null,Object? customers = null,Object? searchQuery = freezed,Object? detailCustomer = freezed,Object? addCustomerSuccess = freezed,Object? updateCustomerSuccess = null,Object? idCustomer = freezed,Object? emailPhoneStatus = freezed,Object? failure = freezed,}) {
  return _then(_CustomerState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,schools: null == schools ? _self._schools : schools // ignore: cast_nullable_to_non_nullable
as List<SchoolEntity>,provinces: null == provinces ? _self._provinces : provinces // ignore: cast_nullable_to_non_nullable
as List<ProvinceEntity>,wards: null == wards ? _self._wards : wards // ignore: cast_nullable_to_non_nullable
as List<WardEntity>,areas: null == areas ? _self._areas : areas // ignore: cast_nullable_to_non_nullable
as List<AreaEntity>,customerCategories: null == customerCategories ? _self._customerCategories : customerCategories // ignore: cast_nullable_to_non_nullable
as List<CustomerCategoryEntity>,customers: null == customers ? _self._customers : customers // ignore: cast_nullable_to_non_nullable
as List<CustomerEntity>,searchQuery: freezed == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String?,detailCustomer: freezed == detailCustomer ? _self.detailCustomer : detailCustomer // ignore: cast_nullable_to_non_nullable
as CustomerEntity?,addCustomerSuccess: freezed == addCustomerSuccess ? _self.addCustomerSuccess : addCustomerSuccess // ignore: cast_nullable_to_non_nullable
as bool?,updateCustomerSuccess: null == updateCustomerSuccess ? _self.updateCustomerSuccess : updateCustomerSuccess // ignore: cast_nullable_to_non_nullable
as bool,idCustomer: freezed == idCustomer ? _self.idCustomer : idCustomer // ignore: cast_nullable_to_non_nullable
as int?,emailPhoneStatus: freezed == emailPhoneStatus ? _self.emailPhoneStatus : emailPhoneStatus // ignore: cast_nullable_to_non_nullable
as EmailPhoneStatusEntity?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}


}

// dart format on
