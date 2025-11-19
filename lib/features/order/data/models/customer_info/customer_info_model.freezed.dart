// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'customer_info_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CustomerInfoModel {

 String? get name; String? get phone; IdNameModel? get province; IdNameModel? get ward; String? get address; IdNameModel? get school;
/// Create a copy of CustomerInfoModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomerInfoModelCopyWith<CustomerInfoModel> get copyWith => _$CustomerInfoModelCopyWithImpl<CustomerInfoModel>(this as CustomerInfoModel, _$identity);

  /// Serializes this CustomerInfoModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerInfoModel&&(identical(other.name, name) || other.name == name)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.province, province) || other.province == province)&&(identical(other.ward, ward) || other.ward == ward)&&(identical(other.address, address) || other.address == address)&&(identical(other.school, school) || other.school == school));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,phone,province,ward,address,school);

@override
String toString() {
  return 'CustomerInfoModel(name: $name, phone: $phone, province: $province, ward: $ward, address: $address, school: $school)';
}


}

/// @nodoc
abstract mixin class $CustomerInfoModelCopyWith<$Res>  {
  factory $CustomerInfoModelCopyWith(CustomerInfoModel value, $Res Function(CustomerInfoModel) _then) = _$CustomerInfoModelCopyWithImpl;
@useResult
$Res call({
 String? name, String? phone, IdNameModel? province, IdNameModel? ward, String? address, IdNameModel? school
});


$IdNameModelCopyWith<$Res>? get province;$IdNameModelCopyWith<$Res>? get ward;$IdNameModelCopyWith<$Res>? get school;

}
/// @nodoc
class _$CustomerInfoModelCopyWithImpl<$Res>
    implements $CustomerInfoModelCopyWith<$Res> {
  _$CustomerInfoModelCopyWithImpl(this._self, this._then);

  final CustomerInfoModel _self;
  final $Res Function(CustomerInfoModel) _then;

/// Create a copy of CustomerInfoModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? phone = freezed,Object? province = freezed,Object? ward = freezed,Object? address = freezed,Object? school = freezed,}) {
  return _then(_self.copyWith(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,province: freezed == province ? _self.province : province // ignore: cast_nullable_to_non_nullable
as IdNameModel?,ward: freezed == ward ? _self.ward : ward // ignore: cast_nullable_to_non_nullable
as IdNameModel?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,school: freezed == school ? _self.school : school // ignore: cast_nullable_to_non_nullable
as IdNameModel?,
  ));
}
/// Create a copy of CustomerInfoModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IdNameModelCopyWith<$Res>? get province {
    if (_self.province == null) {
    return null;
  }

  return $IdNameModelCopyWith<$Res>(_self.province!, (value) {
    return _then(_self.copyWith(province: value));
  });
}/// Create a copy of CustomerInfoModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IdNameModelCopyWith<$Res>? get ward {
    if (_self.ward == null) {
    return null;
  }

  return $IdNameModelCopyWith<$Res>(_self.ward!, (value) {
    return _then(_self.copyWith(ward: value));
  });
}/// Create a copy of CustomerInfoModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IdNameModelCopyWith<$Res>? get school {
    if (_self.school == null) {
    return null;
  }

  return $IdNameModelCopyWith<$Res>(_self.school!, (value) {
    return _then(_self.copyWith(school: value));
  });
}
}


/// Adds pattern-matching-related methods to [CustomerInfoModel].
extension CustomerInfoModelPatterns on CustomerInfoModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomerInfoModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomerInfoModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomerInfoModel value)  $default,){
final _that = this;
switch (_that) {
case _CustomerInfoModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomerInfoModel value)?  $default,){
final _that = this;
switch (_that) {
case _CustomerInfoModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name,  String? phone,  IdNameModel? province,  IdNameModel? ward,  String? address,  IdNameModel? school)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomerInfoModel() when $default != null:
return $default(_that.name,_that.phone,_that.province,_that.ward,_that.address,_that.school);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name,  String? phone,  IdNameModel? province,  IdNameModel? ward,  String? address,  IdNameModel? school)  $default,) {final _that = this;
switch (_that) {
case _CustomerInfoModel():
return $default(_that.name,_that.phone,_that.province,_that.ward,_that.address,_that.school);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name,  String? phone,  IdNameModel? province,  IdNameModel? ward,  String? address,  IdNameModel? school)?  $default,) {final _that = this;
switch (_that) {
case _CustomerInfoModel() when $default != null:
return $default(_that.name,_that.phone,_that.province,_that.ward,_that.address,_that.school);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CustomerInfoModel implements CustomerInfoModel {
   _CustomerInfoModel({required this.name, required this.phone, required this.province, required this.ward, required this.address, required this.school});
  factory _CustomerInfoModel.fromJson(Map<String, dynamic> json) => _$CustomerInfoModelFromJson(json);

@override final  String? name;
@override final  String? phone;
@override final  IdNameModel? province;
@override final  IdNameModel? ward;
@override final  String? address;
@override final  IdNameModel? school;

/// Create a copy of CustomerInfoModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomerInfoModelCopyWith<_CustomerInfoModel> get copyWith => __$CustomerInfoModelCopyWithImpl<_CustomerInfoModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CustomerInfoModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomerInfoModel&&(identical(other.name, name) || other.name == name)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.province, province) || other.province == province)&&(identical(other.ward, ward) || other.ward == ward)&&(identical(other.address, address) || other.address == address)&&(identical(other.school, school) || other.school == school));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,phone,province,ward,address,school);

@override
String toString() {
  return 'CustomerInfoModel(name: $name, phone: $phone, province: $province, ward: $ward, address: $address, school: $school)';
}


}

/// @nodoc
abstract mixin class _$CustomerInfoModelCopyWith<$Res> implements $CustomerInfoModelCopyWith<$Res> {
  factory _$CustomerInfoModelCopyWith(_CustomerInfoModel value, $Res Function(_CustomerInfoModel) _then) = __$CustomerInfoModelCopyWithImpl;
@override @useResult
$Res call({
 String? name, String? phone, IdNameModel? province, IdNameModel? ward, String? address, IdNameModel? school
});


@override $IdNameModelCopyWith<$Res>? get province;@override $IdNameModelCopyWith<$Res>? get ward;@override $IdNameModelCopyWith<$Res>? get school;

}
/// @nodoc
class __$CustomerInfoModelCopyWithImpl<$Res>
    implements _$CustomerInfoModelCopyWith<$Res> {
  __$CustomerInfoModelCopyWithImpl(this._self, this._then);

  final _CustomerInfoModel _self;
  final $Res Function(_CustomerInfoModel) _then;

/// Create a copy of CustomerInfoModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? phone = freezed,Object? province = freezed,Object? ward = freezed,Object? address = freezed,Object? school = freezed,}) {
  return _then(_CustomerInfoModel(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,province: freezed == province ? _self.province : province // ignore: cast_nullable_to_non_nullable
as IdNameModel?,ward: freezed == ward ? _self.ward : ward // ignore: cast_nullable_to_non_nullable
as IdNameModel?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,school: freezed == school ? _self.school : school // ignore: cast_nullable_to_non_nullable
as IdNameModel?,
  ));
}

/// Create a copy of CustomerInfoModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IdNameModelCopyWith<$Res>? get province {
    if (_self.province == null) {
    return null;
  }

  return $IdNameModelCopyWith<$Res>(_self.province!, (value) {
    return _then(_self.copyWith(province: value));
  });
}/// Create a copy of CustomerInfoModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IdNameModelCopyWith<$Res>? get ward {
    if (_self.ward == null) {
    return null;
  }

  return $IdNameModelCopyWith<$Res>(_self.ward!, (value) {
    return _then(_self.copyWith(ward: value));
  });
}/// Create a copy of CustomerInfoModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IdNameModelCopyWith<$Res>? get school {
    if (_self.school == null) {
    return null;
  }

  return $IdNameModelCopyWith<$Res>(_self.school!, (value) {
    return _then(_self.copyWith(school: value));
  });
}
}

// dart format on
