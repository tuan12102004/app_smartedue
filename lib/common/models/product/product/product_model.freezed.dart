// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductModel {

@JsonKey(fromJson: toIntFromDynamic) int? get id; String? get code; String? get name; String? get avatar; String? get desc; List<CatalogModel>? get catalogs; List<AttributeModel>? get attributes; List<VariationModel>? get variations; List<ImageModel>? get images;@JsonKey(fromJson: toDateTimeFromDynamic) DateTime? get createdAt;
/// Create a copy of ProductModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductModelCopyWith<ProductModel> get copyWith => _$ProductModelCopyWithImpl<ProductModel>(this as ProductModel, _$identity);

  /// Serializes this ProductModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductModel&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.avatar, avatar) || other.avatar == avatar)&&(identical(other.desc, desc) || other.desc == desc)&&const DeepCollectionEquality().equals(other.catalogs, catalogs)&&const DeepCollectionEquality().equals(other.attributes, attributes)&&const DeepCollectionEquality().equals(other.variations, variations)&&const DeepCollectionEquality().equals(other.images, images)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,code,name,avatar,desc,const DeepCollectionEquality().hash(catalogs),const DeepCollectionEquality().hash(attributes),const DeepCollectionEquality().hash(variations),const DeepCollectionEquality().hash(images),createdAt);

@override
String toString() {
  return 'ProductModel(id: $id, code: $code, name: $name, avatar: $avatar, desc: $desc, catalogs: $catalogs, attributes: $attributes, variations: $variations, images: $images, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $ProductModelCopyWith<$Res>  {
  factory $ProductModelCopyWith(ProductModel value, $Res Function(ProductModel) _then) = _$ProductModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: toIntFromDynamic) int? id, String? code, String? name, String? avatar, String? desc, List<CatalogModel>? catalogs, List<AttributeModel>? attributes, List<VariationModel>? variations, List<ImageModel>? images,@JsonKey(fromJson: toDateTimeFromDynamic) DateTime? createdAt
});




}
/// @nodoc
class _$ProductModelCopyWithImpl<$Res>
    implements $ProductModelCopyWith<$Res> {
  _$ProductModelCopyWithImpl(this._self, this._then);

  final ProductModel _self;
  final $Res Function(ProductModel) _then;

/// Create a copy of ProductModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? code = freezed,Object? name = freezed,Object? avatar = freezed,Object? desc = freezed,Object? catalogs = freezed,Object? attributes = freezed,Object? variations = freezed,Object? images = freezed,Object? createdAt = freezed,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,avatar: freezed == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as String?,desc: freezed == desc ? _self.desc : desc // ignore: cast_nullable_to_non_nullable
as String?,catalogs: freezed == catalogs ? _self.catalogs : catalogs // ignore: cast_nullable_to_non_nullable
as List<CatalogModel>?,attributes: freezed == attributes ? _self.attributes : attributes // ignore: cast_nullable_to_non_nullable
as List<AttributeModel>?,variations: freezed == variations ? _self.variations : variations // ignore: cast_nullable_to_non_nullable
as List<VariationModel>?,images: freezed == images ? _self.images : images // ignore: cast_nullable_to_non_nullable
as List<ImageModel>?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductModel].
extension ProductModelPatterns on ProductModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductModel value)  $default,){
final _that = this;
switch (_that) {
case _ProductModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductModel value)?  $default,){
final _that = this;
switch (_that) {
case _ProductModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: toIntFromDynamic)  int? id,  String? code,  String? name,  String? avatar,  String? desc,  List<CatalogModel>? catalogs,  List<AttributeModel>? attributes,  List<VariationModel>? variations,  List<ImageModel>? images, @JsonKey(fromJson: toDateTimeFromDynamic)  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductModel() when $default != null:
return $default(_that.id,_that.code,_that.name,_that.avatar,_that.desc,_that.catalogs,_that.attributes,_that.variations,_that.images,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: toIntFromDynamic)  int? id,  String? code,  String? name,  String? avatar,  String? desc,  List<CatalogModel>? catalogs,  List<AttributeModel>? attributes,  List<VariationModel>? variations,  List<ImageModel>? images, @JsonKey(fromJson: toDateTimeFromDynamic)  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _ProductModel():
return $default(_that.id,_that.code,_that.name,_that.avatar,_that.desc,_that.catalogs,_that.attributes,_that.variations,_that.images,_that.createdAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: toIntFromDynamic)  int? id,  String? code,  String? name,  String? avatar,  String? desc,  List<CatalogModel>? catalogs,  List<AttributeModel>? attributes,  List<VariationModel>? variations,  List<ImageModel>? images, @JsonKey(fromJson: toDateTimeFromDynamic)  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _ProductModel() when $default != null:
return $default(_that.id,_that.code,_that.name,_that.avatar,_that.desc,_that.catalogs,_that.attributes,_that.variations,_that.images,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductModel implements ProductModel {
   _ProductModel({@JsonKey(fromJson: toIntFromDynamic) required this.id, required this.code, required this.name, required this.avatar, required this.desc, required final  List<CatalogModel>? catalogs, required final  List<AttributeModel>? attributes, required final  List<VariationModel>? variations, required final  List<ImageModel>? images, @JsonKey(fromJson: toDateTimeFromDynamic) required this.createdAt}): _catalogs = catalogs,_attributes = attributes,_variations = variations,_images = images;
  factory _ProductModel.fromJson(Map<String, dynamic> json) => _$ProductModelFromJson(json);

@override@JsonKey(fromJson: toIntFromDynamic) final  int? id;
@override final  String? code;
@override final  String? name;
@override final  String? avatar;
@override final  String? desc;
 final  List<CatalogModel>? _catalogs;
@override List<CatalogModel>? get catalogs {
  final value = _catalogs;
  if (value == null) return null;
  if (_catalogs is EqualUnmodifiableListView) return _catalogs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<AttributeModel>? _attributes;
@override List<AttributeModel>? get attributes {
  final value = _attributes;
  if (value == null) return null;
  if (_attributes is EqualUnmodifiableListView) return _attributes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<VariationModel>? _variations;
@override List<VariationModel>? get variations {
  final value = _variations;
  if (value == null) return null;
  if (_variations is EqualUnmodifiableListView) return _variations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<ImageModel>? _images;
@override List<ImageModel>? get images {
  final value = _images;
  if (value == null) return null;
  if (_images is EqualUnmodifiableListView) return _images;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(fromJson: toDateTimeFromDynamic) final  DateTime? createdAt;

/// Create a copy of ProductModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductModelCopyWith<_ProductModel> get copyWith => __$ProductModelCopyWithImpl<_ProductModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductModel&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.avatar, avatar) || other.avatar == avatar)&&(identical(other.desc, desc) || other.desc == desc)&&const DeepCollectionEquality().equals(other._catalogs, _catalogs)&&const DeepCollectionEquality().equals(other._attributes, _attributes)&&const DeepCollectionEquality().equals(other._variations, _variations)&&const DeepCollectionEquality().equals(other._images, _images)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,code,name,avatar,desc,const DeepCollectionEquality().hash(_catalogs),const DeepCollectionEquality().hash(_attributes),const DeepCollectionEquality().hash(_variations),const DeepCollectionEquality().hash(_images),createdAt);

@override
String toString() {
  return 'ProductModel(id: $id, code: $code, name: $name, avatar: $avatar, desc: $desc, catalogs: $catalogs, attributes: $attributes, variations: $variations, images: $images, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$ProductModelCopyWith<$Res> implements $ProductModelCopyWith<$Res> {
  factory _$ProductModelCopyWith(_ProductModel value, $Res Function(_ProductModel) _then) = __$ProductModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: toIntFromDynamic) int? id, String? code, String? name, String? avatar, String? desc, List<CatalogModel>? catalogs, List<AttributeModel>? attributes, List<VariationModel>? variations, List<ImageModel>? images,@JsonKey(fromJson: toDateTimeFromDynamic) DateTime? createdAt
});




}
/// @nodoc
class __$ProductModelCopyWithImpl<$Res>
    implements _$ProductModelCopyWith<$Res> {
  __$ProductModelCopyWithImpl(this._self, this._then);

  final _ProductModel _self;
  final $Res Function(_ProductModel) _then;

/// Create a copy of ProductModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? code = freezed,Object? name = freezed,Object? avatar = freezed,Object? desc = freezed,Object? catalogs = freezed,Object? attributes = freezed,Object? variations = freezed,Object? images = freezed,Object? createdAt = freezed,}) {
  return _then(_ProductModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,avatar: freezed == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as String?,desc: freezed == desc ? _self.desc : desc // ignore: cast_nullable_to_non_nullable
as String?,catalogs: freezed == catalogs ? _self._catalogs : catalogs // ignore: cast_nullable_to_non_nullable
as List<CatalogModel>?,attributes: freezed == attributes ? _self._attributes : attributes // ignore: cast_nullable_to_non_nullable
as List<AttributeModel>?,variations: freezed == variations ? _self._variations : variations // ignore: cast_nullable_to_non_nullable
as List<VariationModel>?,images: freezed == images ? _self._images : images // ignore: cast_nullable_to_non_nullable
as List<ImageModel>?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
