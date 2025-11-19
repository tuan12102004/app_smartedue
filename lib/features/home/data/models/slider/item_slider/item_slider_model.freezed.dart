// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'item_slider_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ItemSliderModel {

@JsonKey(fromJson: toIntFromDynamic) int? get id; String? get title; String? get link;@JsonKey(fromJson: toIntFromDynamic) int? get position; String? get image; String? get mobileImage;
/// Create a copy of ItemSliderModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemSliderModelCopyWith<ItemSliderModel> get copyWith => _$ItemSliderModelCopyWithImpl<ItemSliderModel>(this as ItemSliderModel, _$identity);

  /// Serializes this ItemSliderModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemSliderModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.link, link) || other.link == link)&&(identical(other.position, position) || other.position == position)&&(identical(other.image, image) || other.image == image)&&(identical(other.mobileImage, mobileImage) || other.mobileImage == mobileImage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,link,position,image,mobileImage);

@override
String toString() {
  return 'ItemSliderModel(id: $id, title: $title, link: $link, position: $position, image: $image, mobileImage: $mobileImage)';
}


}

/// @nodoc
abstract mixin class $ItemSliderModelCopyWith<$Res>  {
  factory $ItemSliderModelCopyWith(ItemSliderModel value, $Res Function(ItemSliderModel) _then) = _$ItemSliderModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: toIntFromDynamic) int? id, String? title, String? link,@JsonKey(fromJson: toIntFromDynamic) int? position, String? image, String? mobileImage
});




}
/// @nodoc
class _$ItemSliderModelCopyWithImpl<$Res>
    implements $ItemSliderModelCopyWith<$Res> {
  _$ItemSliderModelCopyWithImpl(this._self, this._then);

  final ItemSliderModel _self;
  final $Res Function(ItemSliderModel) _then;

/// Create a copy of ItemSliderModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? title = freezed,Object? link = freezed,Object? position = freezed,Object? image = freezed,Object? mobileImage = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,link: freezed == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as String?,position: freezed == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,mobileImage: freezed == mobileImage ? _self.mobileImage : mobileImage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemSliderModel].
extension ItemSliderModelPatterns on ItemSliderModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemSliderModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemSliderModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemSliderModel value)  $default,){
final _that = this;
switch (_that) {
case _ItemSliderModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemSliderModel value)?  $default,){
final _that = this;
switch (_that) {
case _ItemSliderModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: toIntFromDynamic)  int? id,  String? title,  String? link, @JsonKey(fromJson: toIntFromDynamic)  int? position,  String? image,  String? mobileImage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemSliderModel() when $default != null:
return $default(_that.id,_that.title,_that.link,_that.position,_that.image,_that.mobileImage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: toIntFromDynamic)  int? id,  String? title,  String? link, @JsonKey(fromJson: toIntFromDynamic)  int? position,  String? image,  String? mobileImage)  $default,) {final _that = this;
switch (_that) {
case _ItemSliderModel():
return $default(_that.id,_that.title,_that.link,_that.position,_that.image,_that.mobileImage);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: toIntFromDynamic)  int? id,  String? title,  String? link, @JsonKey(fromJson: toIntFromDynamic)  int? position,  String? image,  String? mobileImage)?  $default,) {final _that = this;
switch (_that) {
case _ItemSliderModel() when $default != null:
return $default(_that.id,_that.title,_that.link,_that.position,_that.image,_that.mobileImage);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ItemSliderModel implements ItemSliderModel {
   _ItemSliderModel({@JsonKey(fromJson: toIntFromDynamic) required this.id, required this.title, required this.link, @JsonKey(fromJson: toIntFromDynamic) required this.position, required this.image, required this.mobileImage});
  factory _ItemSliderModel.fromJson(Map<String, dynamic> json) => _$ItemSliderModelFromJson(json);

@override@JsonKey(fromJson: toIntFromDynamic) final  int? id;
@override final  String? title;
@override final  String? link;
@override@JsonKey(fromJson: toIntFromDynamic) final  int? position;
@override final  String? image;
@override final  String? mobileImage;

/// Create a copy of ItemSliderModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemSliderModelCopyWith<_ItemSliderModel> get copyWith => __$ItemSliderModelCopyWithImpl<_ItemSliderModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemSliderModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemSliderModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.link, link) || other.link == link)&&(identical(other.position, position) || other.position == position)&&(identical(other.image, image) || other.image == image)&&(identical(other.mobileImage, mobileImage) || other.mobileImage == mobileImage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,link,position,image,mobileImage);

@override
String toString() {
  return 'ItemSliderModel(id: $id, title: $title, link: $link, position: $position, image: $image, mobileImage: $mobileImage)';
}


}

/// @nodoc
abstract mixin class _$ItemSliderModelCopyWith<$Res> implements $ItemSliderModelCopyWith<$Res> {
  factory _$ItemSliderModelCopyWith(_ItemSliderModel value, $Res Function(_ItemSliderModel) _then) = __$ItemSliderModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: toIntFromDynamic) int? id, String? title, String? link,@JsonKey(fromJson: toIntFromDynamic) int? position, String? image, String? mobileImage
});




}
/// @nodoc
class __$ItemSliderModelCopyWithImpl<$Res>
    implements _$ItemSliderModelCopyWith<$Res> {
  __$ItemSliderModelCopyWithImpl(this._self, this._then);

  final _ItemSliderModel _self;
  final $Res Function(_ItemSliderModel) _then;

/// Create a copy of ItemSliderModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? title = freezed,Object? link = freezed,Object? position = freezed,Object? image = freezed,Object? mobileImage = freezed,}) {
  return _then(_ItemSliderModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,link: freezed == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as String?,position: freezed == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,mobileImage: freezed == mobileImage ? _self.mobileImage : mobileImage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
