// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'support_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SupportModel {

@JsonKey(fromJson: toIntFromDynamic) int? get id; String? get title; String? get content; String? get type;
/// Create a copy of SupportModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SupportModelCopyWith<SupportModel> get copyWith => _$SupportModelCopyWithImpl<SupportModel>(this as SupportModel, _$identity);

  /// Serializes this SupportModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SupportModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.content, content) || other.content == content)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,content,type);

@override
String toString() {
  return 'SupportModel(id: $id, title: $title, content: $content, type: $type)';
}


}

/// @nodoc
abstract mixin class $SupportModelCopyWith<$Res>  {
  factory $SupportModelCopyWith(SupportModel value, $Res Function(SupportModel) _then) = _$SupportModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: toIntFromDynamic) int? id, String? title, String? content, String? type
});




}
/// @nodoc
class _$SupportModelCopyWithImpl<$Res>
    implements $SupportModelCopyWith<$Res> {
  _$SupportModelCopyWithImpl(this._self, this._then);

  final SupportModel _self;
  final $Res Function(SupportModel) _then;

/// Create a copy of SupportModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? title = freezed,Object? content = freezed,Object? type = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,content: freezed == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SupportModel].
extension SupportModelPatterns on SupportModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SupportModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SupportModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SupportModel value)  $default,){
final _that = this;
switch (_that) {
case _SupportModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SupportModel value)?  $default,){
final _that = this;
switch (_that) {
case _SupportModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: toIntFromDynamic)  int? id,  String? title,  String? content,  String? type)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SupportModel() when $default != null:
return $default(_that.id,_that.title,_that.content,_that.type);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: toIntFromDynamic)  int? id,  String? title,  String? content,  String? type)  $default,) {final _that = this;
switch (_that) {
case _SupportModel():
return $default(_that.id,_that.title,_that.content,_that.type);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: toIntFromDynamic)  int? id,  String? title,  String? content,  String? type)?  $default,) {final _that = this;
switch (_that) {
case _SupportModel() when $default != null:
return $default(_that.id,_that.title,_that.content,_that.type);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SupportModel implements SupportModel {
   _SupportModel({@JsonKey(fromJson: toIntFromDynamic) required this.id, required this.title, required this.content, required this.type});
  factory _SupportModel.fromJson(Map<String, dynamic> json) => _$SupportModelFromJson(json);

@override@JsonKey(fromJson: toIntFromDynamic) final  int? id;
@override final  String? title;
@override final  String? content;
@override final  String? type;

/// Create a copy of SupportModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SupportModelCopyWith<_SupportModel> get copyWith => __$SupportModelCopyWithImpl<_SupportModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SupportModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SupportModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.content, content) || other.content == content)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,content,type);

@override
String toString() {
  return 'SupportModel(id: $id, title: $title, content: $content, type: $type)';
}


}

/// @nodoc
abstract mixin class _$SupportModelCopyWith<$Res> implements $SupportModelCopyWith<$Res> {
  factory _$SupportModelCopyWith(_SupportModel value, $Res Function(_SupportModel) _then) = __$SupportModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: toIntFromDynamic) int? id, String? title, String? content, String? type
});




}
/// @nodoc
class __$SupportModelCopyWithImpl<$Res>
    implements _$SupportModelCopyWith<$Res> {
  __$SupportModelCopyWithImpl(this._self, this._then);

  final _SupportModel _self;
  final $Res Function(_SupportModel) _then;

/// Create a copy of SupportModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? title = freezed,Object? content = freezed,Object? type = freezed,}) {
  return _then(_SupportModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,content: freezed == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
