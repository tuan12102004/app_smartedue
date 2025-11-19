// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'setting_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SettingModel {

@JsonKey(fromJson: toIntFromDynamic) int? get id; String? get settingKey; String? get settingName; String? get plainValue; String? get desc;
/// Create a copy of SettingModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettingModelCopyWith<SettingModel> get copyWith => _$SettingModelCopyWithImpl<SettingModel>(this as SettingModel, _$identity);

  /// Serializes this SettingModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingModel&&(identical(other.id, id) || other.id == id)&&(identical(other.settingKey, settingKey) || other.settingKey == settingKey)&&(identical(other.settingName, settingName) || other.settingName == settingName)&&(identical(other.plainValue, plainValue) || other.plainValue == plainValue)&&(identical(other.desc, desc) || other.desc == desc));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,settingKey,settingName,plainValue,desc);

@override
String toString() {
  return 'SettingModel(id: $id, settingKey: $settingKey, settingName: $settingName, plainValue: $plainValue, desc: $desc)';
}


}

/// @nodoc
abstract mixin class $SettingModelCopyWith<$Res>  {
  factory $SettingModelCopyWith(SettingModel value, $Res Function(SettingModel) _then) = _$SettingModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: toIntFromDynamic) int? id, String? settingKey, String? settingName, String? plainValue, String? desc
});




}
/// @nodoc
class _$SettingModelCopyWithImpl<$Res>
    implements $SettingModelCopyWith<$Res> {
  _$SettingModelCopyWithImpl(this._self, this._then);

  final SettingModel _self;
  final $Res Function(SettingModel) _then;

/// Create a copy of SettingModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? settingKey = freezed,Object? settingName = freezed,Object? plainValue = freezed,Object? desc = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,settingKey: freezed == settingKey ? _self.settingKey : settingKey // ignore: cast_nullable_to_non_nullable
as String?,settingName: freezed == settingName ? _self.settingName : settingName // ignore: cast_nullable_to_non_nullable
as String?,plainValue: freezed == plainValue ? _self.plainValue : plainValue // ignore: cast_nullable_to_non_nullable
as String?,desc: freezed == desc ? _self.desc : desc // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SettingModel].
extension SettingModelPatterns on SettingModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SettingModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SettingModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SettingModel value)  $default,){
final _that = this;
switch (_that) {
case _SettingModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SettingModel value)?  $default,){
final _that = this;
switch (_that) {
case _SettingModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: toIntFromDynamic)  int? id,  String? settingKey,  String? settingName,  String? plainValue,  String? desc)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SettingModel() when $default != null:
return $default(_that.id,_that.settingKey,_that.settingName,_that.plainValue,_that.desc);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: toIntFromDynamic)  int? id,  String? settingKey,  String? settingName,  String? plainValue,  String? desc)  $default,) {final _that = this;
switch (_that) {
case _SettingModel():
return $default(_that.id,_that.settingKey,_that.settingName,_that.plainValue,_that.desc);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: toIntFromDynamic)  int? id,  String? settingKey,  String? settingName,  String? plainValue,  String? desc)?  $default,) {final _that = this;
switch (_that) {
case _SettingModel() when $default != null:
return $default(_that.id,_that.settingKey,_that.settingName,_that.plainValue,_that.desc);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SettingModel implements SettingModel {
   _SettingModel({@JsonKey(fromJson: toIntFromDynamic) required this.id, required this.settingKey, required this.settingName, required this.plainValue, required this.desc});
  factory _SettingModel.fromJson(Map<String, dynamic> json) => _$SettingModelFromJson(json);

@override@JsonKey(fromJson: toIntFromDynamic) final  int? id;
@override final  String? settingKey;
@override final  String? settingName;
@override final  String? plainValue;
@override final  String? desc;

/// Create a copy of SettingModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SettingModelCopyWith<_SettingModel> get copyWith => __$SettingModelCopyWithImpl<_SettingModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SettingModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SettingModel&&(identical(other.id, id) || other.id == id)&&(identical(other.settingKey, settingKey) || other.settingKey == settingKey)&&(identical(other.settingName, settingName) || other.settingName == settingName)&&(identical(other.plainValue, plainValue) || other.plainValue == plainValue)&&(identical(other.desc, desc) || other.desc == desc));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,settingKey,settingName,plainValue,desc);

@override
String toString() {
  return 'SettingModel(id: $id, settingKey: $settingKey, settingName: $settingName, plainValue: $plainValue, desc: $desc)';
}


}

/// @nodoc
abstract mixin class _$SettingModelCopyWith<$Res> implements $SettingModelCopyWith<$Res> {
  factory _$SettingModelCopyWith(_SettingModel value, $Res Function(_SettingModel) _then) = __$SettingModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: toIntFromDynamic) int? id, String? settingKey, String? settingName, String? plainValue, String? desc
});




}
/// @nodoc
class __$SettingModelCopyWithImpl<$Res>
    implements _$SettingModelCopyWith<$Res> {
  __$SettingModelCopyWithImpl(this._self, this._then);

  final _SettingModel _self;
  final $Res Function(_SettingModel) _then;

/// Create a copy of SettingModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? settingKey = freezed,Object? settingName = freezed,Object? plainValue = freezed,Object? desc = freezed,}) {
  return _then(_SettingModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,settingKey: freezed == settingKey ? _self.settingKey : settingKey // ignore: cast_nullable_to_non_nullable
as String?,settingName: freezed == settingName ? _self.settingName : settingName // ignore: cast_nullable_to_non_nullable
as String?,plainValue: freezed == plainValue ? _self.plainValue : plainValue // ignore: cast_nullable_to_non_nullable
as String?,desc: freezed == desc ? _self.desc : desc // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
