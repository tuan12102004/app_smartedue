// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'noti_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NotiModel {

@JsonKey(fromJson: toIntFromDynamic) int? get id; String? get title; String? get message;@JsonKey(fromJson: toIntFromDynamic) int? get status; String? get createdAt;
/// Create a copy of NotiModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotiModelCopyWith<NotiModel> get copyWith => _$NotiModelCopyWithImpl<NotiModel>(this as NotiModel, _$identity);

  /// Serializes this NotiModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotiModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.message, message) || other.message == message)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,message,status,createdAt);

@override
String toString() {
  return 'NotiModel(id: $id, title: $title, message: $message, status: $status, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $NotiModelCopyWith<$Res>  {
  factory $NotiModelCopyWith(NotiModel value, $Res Function(NotiModel) _then) = _$NotiModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: toIntFromDynamic) int? id, String? title, String? message,@JsonKey(fromJson: toIntFromDynamic) int? status, String? createdAt
});




}
/// @nodoc
class _$NotiModelCopyWithImpl<$Res>
    implements $NotiModelCopyWith<$Res> {
  _$NotiModelCopyWithImpl(this._self, this._then);

  final NotiModel _self;
  final $Res Function(NotiModel) _then;

/// Create a copy of NotiModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? title = freezed,Object? message = freezed,Object? status = freezed,Object? createdAt = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [NotiModel].
extension NotiModelPatterns on NotiModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotiModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotiModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotiModel value)  $default,){
final _that = this;
switch (_that) {
case _NotiModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotiModel value)?  $default,){
final _that = this;
switch (_that) {
case _NotiModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: toIntFromDynamic)  int? id,  String? title,  String? message, @JsonKey(fromJson: toIntFromDynamic)  int? status,  String? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotiModel() when $default != null:
return $default(_that.id,_that.title,_that.message,_that.status,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: toIntFromDynamic)  int? id,  String? title,  String? message, @JsonKey(fromJson: toIntFromDynamic)  int? status,  String? createdAt)  $default,) {final _that = this;
switch (_that) {
case _NotiModel():
return $default(_that.id,_that.title,_that.message,_that.status,_that.createdAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: toIntFromDynamic)  int? id,  String? title,  String? message, @JsonKey(fromJson: toIntFromDynamic)  int? status,  String? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _NotiModel() when $default != null:
return $default(_that.id,_that.title,_that.message,_that.status,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NotiModel implements NotiModel {
   _NotiModel({@JsonKey(fromJson: toIntFromDynamic) required this.id, required this.title, required this.message, @JsonKey(fromJson: toIntFromDynamic) required this.status, required this.createdAt});
  factory _NotiModel.fromJson(Map<String, dynamic> json) => _$NotiModelFromJson(json);

@override@JsonKey(fromJson: toIntFromDynamic) final  int? id;
@override final  String? title;
@override final  String? message;
@override@JsonKey(fromJson: toIntFromDynamic) final  int? status;
@override final  String? createdAt;

/// Create a copy of NotiModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotiModelCopyWith<_NotiModel> get copyWith => __$NotiModelCopyWithImpl<_NotiModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotiModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotiModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.message, message) || other.message == message)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,message,status,createdAt);

@override
String toString() {
  return 'NotiModel(id: $id, title: $title, message: $message, status: $status, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$NotiModelCopyWith<$Res> implements $NotiModelCopyWith<$Res> {
  factory _$NotiModelCopyWith(_NotiModel value, $Res Function(_NotiModel) _then) = __$NotiModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: toIntFromDynamic) int? id, String? title, String? message,@JsonKey(fromJson: toIntFromDynamic) int? status, String? createdAt
});




}
/// @nodoc
class __$NotiModelCopyWithImpl<$Res>
    implements _$NotiModelCopyWith<$Res> {
  __$NotiModelCopyWithImpl(this._self, this._then);

  final _NotiModel _self;
  final $Res Function(_NotiModel) _then;

/// Create a copy of NotiModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? title = freezed,Object? message = freezed,Object? status = freezed,Object? createdAt = freezed,}) {
  return _then(_NotiModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
