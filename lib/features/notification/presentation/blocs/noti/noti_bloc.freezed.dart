// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'noti_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NotiState {

 bool get isLoading; List<NotiEntity>? get notiList; int? get countUnread; bool get resultReadAll; NotiEntity? get detailNoti; bool get resultDelete; Failure? get failure;
/// Create a copy of NotiState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotiStateCopyWith<NotiState> get copyWith => _$NotiStateCopyWithImpl<NotiState>(this as NotiState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotiState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other.notiList, notiList)&&(identical(other.countUnread, countUnread) || other.countUnread == countUnread)&&(identical(other.resultReadAll, resultReadAll) || other.resultReadAll == resultReadAll)&&(identical(other.detailNoti, detailNoti) || other.detailNoti == detailNoti)&&(identical(other.resultDelete, resultDelete) || other.resultDelete == resultDelete)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(notiList),countUnread,resultReadAll,detailNoti,resultDelete,failure);

@override
String toString() {
  return 'NotiState(isLoading: $isLoading, notiList: $notiList, countUnread: $countUnread, resultReadAll: $resultReadAll, detailNoti: $detailNoti, resultDelete: $resultDelete, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $NotiStateCopyWith<$Res>  {
  factory $NotiStateCopyWith(NotiState value, $Res Function(NotiState) _then) = _$NotiStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, List<NotiEntity>? notiList, int? countUnread, bool resultReadAll, NotiEntity? detailNoti, bool resultDelete, Failure? failure
});




}
/// @nodoc
class _$NotiStateCopyWithImpl<$Res>
    implements $NotiStateCopyWith<$Res> {
  _$NotiStateCopyWithImpl(this._self, this._then);

  final NotiState _self;
  final $Res Function(NotiState) _then;

/// Create a copy of NotiState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? notiList = freezed,Object? countUnread = freezed,Object? resultReadAll = null,Object? detailNoti = freezed,Object? resultDelete = null,Object? failure = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,notiList: freezed == notiList ? _self.notiList : notiList // ignore: cast_nullable_to_non_nullable
as List<NotiEntity>?,countUnread: freezed == countUnread ? _self.countUnread : countUnread // ignore: cast_nullable_to_non_nullable
as int?,resultReadAll: null == resultReadAll ? _self.resultReadAll : resultReadAll // ignore: cast_nullable_to_non_nullable
as bool,detailNoti: freezed == detailNoti ? _self.detailNoti : detailNoti // ignore: cast_nullable_to_non_nullable
as NotiEntity?,resultDelete: null == resultDelete ? _self.resultDelete : resultDelete // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

}


/// Adds pattern-matching-related methods to [NotiState].
extension NotiStatePatterns on NotiState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotiState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotiState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotiState value)  $default,){
final _that = this;
switch (_that) {
case _NotiState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotiState value)?  $default,){
final _that = this;
switch (_that) {
case _NotiState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  List<NotiEntity>? notiList,  int? countUnread,  bool resultReadAll,  NotiEntity? detailNoti,  bool resultDelete,  Failure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotiState() when $default != null:
return $default(_that.isLoading,_that.notiList,_that.countUnread,_that.resultReadAll,_that.detailNoti,_that.resultDelete,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  List<NotiEntity>? notiList,  int? countUnread,  bool resultReadAll,  NotiEntity? detailNoti,  bool resultDelete,  Failure? failure)  $default,) {final _that = this;
switch (_that) {
case _NotiState():
return $default(_that.isLoading,_that.notiList,_that.countUnread,_that.resultReadAll,_that.detailNoti,_that.resultDelete,_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  List<NotiEntity>? notiList,  int? countUnread,  bool resultReadAll,  NotiEntity? detailNoti,  bool resultDelete,  Failure? failure)?  $default,) {final _that = this;
switch (_that) {
case _NotiState() when $default != null:
return $default(_that.isLoading,_that.notiList,_that.countUnread,_that.resultReadAll,_that.detailNoti,_that.resultDelete,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _NotiState implements NotiState {
  const _NotiState({this.isLoading = false, final  List<NotiEntity>? notiList, this.countUnread, this.resultReadAll = false, this.detailNoti, this.resultDelete = false, this.failure}): _notiList = notiList;
  

@override@JsonKey() final  bool isLoading;
 final  List<NotiEntity>? _notiList;
@override List<NotiEntity>? get notiList {
  final value = _notiList;
  if (value == null) return null;
  if (_notiList is EqualUnmodifiableListView) return _notiList;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  int? countUnread;
@override@JsonKey() final  bool resultReadAll;
@override final  NotiEntity? detailNoti;
@override@JsonKey() final  bool resultDelete;
@override final  Failure? failure;

/// Create a copy of NotiState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotiStateCopyWith<_NotiState> get copyWith => __$NotiStateCopyWithImpl<_NotiState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotiState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&const DeepCollectionEquality().equals(other._notiList, _notiList)&&(identical(other.countUnread, countUnread) || other.countUnread == countUnread)&&(identical(other.resultReadAll, resultReadAll) || other.resultReadAll == resultReadAll)&&(identical(other.detailNoti, detailNoti) || other.detailNoti == detailNoti)&&(identical(other.resultDelete, resultDelete) || other.resultDelete == resultDelete)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,const DeepCollectionEquality().hash(_notiList),countUnread,resultReadAll,detailNoti,resultDelete,failure);

@override
String toString() {
  return 'NotiState(isLoading: $isLoading, notiList: $notiList, countUnread: $countUnread, resultReadAll: $resultReadAll, detailNoti: $detailNoti, resultDelete: $resultDelete, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$NotiStateCopyWith<$Res> implements $NotiStateCopyWith<$Res> {
  factory _$NotiStateCopyWith(_NotiState value, $Res Function(_NotiState) _then) = __$NotiStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, List<NotiEntity>? notiList, int? countUnread, bool resultReadAll, NotiEntity? detailNoti, bool resultDelete, Failure? failure
});




}
/// @nodoc
class __$NotiStateCopyWithImpl<$Res>
    implements _$NotiStateCopyWith<$Res> {
  __$NotiStateCopyWithImpl(this._self, this._then);

  final _NotiState _self;
  final $Res Function(_NotiState) _then;

/// Create a copy of NotiState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? notiList = freezed,Object? countUnread = freezed,Object? resultReadAll = null,Object? detailNoti = freezed,Object? resultDelete = null,Object? failure = freezed,}) {
  return _then(_NotiState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,notiList: freezed == notiList ? _self._notiList : notiList // ignore: cast_nullable_to_non_nullable
as List<NotiEntity>?,countUnread: freezed == countUnread ? _self.countUnread : countUnread // ignore: cast_nullable_to_non_nullable
as int?,resultReadAll: null == resultReadAll ? _self.resultReadAll : resultReadAll // ignore: cast_nullable_to_non_nullable
as bool,detailNoti: freezed == detailNoti ? _self.detailNoti : detailNoti // ignore: cast_nullable_to_non_nullable
as NotiEntity?,resultDelete: null == resultDelete ? _self.resultDelete : resultDelete // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}


}

/// @nodoc
mixin _$NotiEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotiEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NotiEvent()';
}


}

/// @nodoc
class $NotiEventCopyWith<$Res>  {
$NotiEventCopyWith(NotiEvent _, $Res Function(NotiEvent) __);
}


/// Adds pattern-matching-related methods to [NotiEvent].
extension NotiEventPatterns on NotiEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CountUnread value)?  countUnread,TResult Function( SaveNotiList value)?  saveNotiList,TResult Function( ReadAllNoti value)?  readAllNoti,TResult Function( GetDetailNoti value)?  getDetailNoti,TResult Function( ReadNoti value)?  readNoti,TResult Function( DeleteNoti value)?  deleteNoti,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CountUnread() when countUnread != null:
return countUnread(_that);case SaveNotiList() when saveNotiList != null:
return saveNotiList(_that);case ReadAllNoti() when readAllNoti != null:
return readAllNoti(_that);case GetDetailNoti() when getDetailNoti != null:
return getDetailNoti(_that);case ReadNoti() when readNoti != null:
return readNoti(_that);case DeleteNoti() when deleteNoti != null:
return deleteNoti(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CountUnread value)  countUnread,required TResult Function( SaveNotiList value)  saveNotiList,required TResult Function( ReadAllNoti value)  readAllNoti,required TResult Function( GetDetailNoti value)  getDetailNoti,required TResult Function( ReadNoti value)  readNoti,required TResult Function( DeleteNoti value)  deleteNoti,}){
final _that = this;
switch (_that) {
case CountUnread():
return countUnread(_that);case SaveNotiList():
return saveNotiList(_that);case ReadAllNoti():
return readAllNoti(_that);case GetDetailNoti():
return getDetailNoti(_that);case ReadNoti():
return readNoti(_that);case DeleteNoti():
return deleteNoti(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CountUnread value)?  countUnread,TResult? Function( SaveNotiList value)?  saveNotiList,TResult? Function( ReadAllNoti value)?  readAllNoti,TResult? Function( GetDetailNoti value)?  getDetailNoti,TResult? Function( ReadNoti value)?  readNoti,TResult? Function( DeleteNoti value)?  deleteNoti,}){
final _that = this;
switch (_that) {
case CountUnread() when countUnread != null:
return countUnread(_that);case SaveNotiList() when saveNotiList != null:
return saveNotiList(_that);case ReadAllNoti() when readAllNoti != null:
return readAllNoti(_that);case GetDetailNoti() when getDetailNoti != null:
return getDetailNoti(_that);case ReadNoti() when readNoti != null:
return readNoti(_that);case DeleteNoti() when deleteNoti != null:
return deleteNoti(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  countUnread,TResult Function( List<NotiEntity> notiList)?  saveNotiList,TResult Function()?  readAllNoti,TResult Function( int id)?  getDetailNoti,TResult Function( int id)?  readNoti,TResult Function( int id)?  deleteNoti,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CountUnread() when countUnread != null:
return countUnread();case SaveNotiList() when saveNotiList != null:
return saveNotiList(_that.notiList);case ReadAllNoti() when readAllNoti != null:
return readAllNoti();case GetDetailNoti() when getDetailNoti != null:
return getDetailNoti(_that.id);case ReadNoti() when readNoti != null:
return readNoti(_that.id);case DeleteNoti() when deleteNoti != null:
return deleteNoti(_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  countUnread,required TResult Function( List<NotiEntity> notiList)  saveNotiList,required TResult Function()  readAllNoti,required TResult Function( int id)  getDetailNoti,required TResult Function( int id)  readNoti,required TResult Function( int id)  deleteNoti,}) {final _that = this;
switch (_that) {
case CountUnread():
return countUnread();case SaveNotiList():
return saveNotiList(_that.notiList);case ReadAllNoti():
return readAllNoti();case GetDetailNoti():
return getDetailNoti(_that.id);case ReadNoti():
return readNoti(_that.id);case DeleteNoti():
return deleteNoti(_that.id);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  countUnread,TResult? Function( List<NotiEntity> notiList)?  saveNotiList,TResult? Function()?  readAllNoti,TResult? Function( int id)?  getDetailNoti,TResult? Function( int id)?  readNoti,TResult? Function( int id)?  deleteNoti,}) {final _that = this;
switch (_that) {
case CountUnread() when countUnread != null:
return countUnread();case SaveNotiList() when saveNotiList != null:
return saveNotiList(_that.notiList);case ReadAllNoti() when readAllNoti != null:
return readAllNoti();case GetDetailNoti() when getDetailNoti != null:
return getDetailNoti(_that.id);case ReadNoti() when readNoti != null:
return readNoti(_that.id);case DeleteNoti() when deleteNoti != null:
return deleteNoti(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class CountUnread implements NotiEvent {
  const CountUnread();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CountUnread);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NotiEvent.countUnread()';
}


}




/// @nodoc


class SaveNotiList implements NotiEvent {
  const SaveNotiList(final  List<NotiEntity> notiList): _notiList = notiList;
  

 final  List<NotiEntity> _notiList;
 List<NotiEntity> get notiList {
  if (_notiList is EqualUnmodifiableListView) return _notiList;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notiList);
}


/// Create a copy of NotiEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SaveNotiListCopyWith<SaveNotiList> get copyWith => _$SaveNotiListCopyWithImpl<SaveNotiList>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SaveNotiList&&const DeepCollectionEquality().equals(other._notiList, _notiList));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_notiList));

@override
String toString() {
  return 'NotiEvent.saveNotiList(notiList: $notiList)';
}


}

/// @nodoc
abstract mixin class $SaveNotiListCopyWith<$Res> implements $NotiEventCopyWith<$Res> {
  factory $SaveNotiListCopyWith(SaveNotiList value, $Res Function(SaveNotiList) _then) = _$SaveNotiListCopyWithImpl;
@useResult
$Res call({
 List<NotiEntity> notiList
});




}
/// @nodoc
class _$SaveNotiListCopyWithImpl<$Res>
    implements $SaveNotiListCopyWith<$Res> {
  _$SaveNotiListCopyWithImpl(this._self, this._then);

  final SaveNotiList _self;
  final $Res Function(SaveNotiList) _then;

/// Create a copy of NotiEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? notiList = null,}) {
  return _then(SaveNotiList(
null == notiList ? _self._notiList : notiList // ignore: cast_nullable_to_non_nullable
as List<NotiEntity>,
  ));
}


}

/// @nodoc


class ReadAllNoti implements NotiEvent {
  const ReadAllNoti();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReadAllNoti);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NotiEvent.readAllNoti()';
}


}




/// @nodoc


class GetDetailNoti implements NotiEvent {
  const GetDetailNoti({required this.id});
  

 final  int id;

/// Create a copy of NotiEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetDetailNotiCopyWith<GetDetailNoti> get copyWith => _$GetDetailNotiCopyWithImpl<GetDetailNoti>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetDetailNoti&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'NotiEvent.getDetailNoti(id: $id)';
}


}

/// @nodoc
abstract mixin class $GetDetailNotiCopyWith<$Res> implements $NotiEventCopyWith<$Res> {
  factory $GetDetailNotiCopyWith(GetDetailNoti value, $Res Function(GetDetailNoti) _then) = _$GetDetailNotiCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$GetDetailNotiCopyWithImpl<$Res>
    implements $GetDetailNotiCopyWith<$Res> {
  _$GetDetailNotiCopyWithImpl(this._self, this._then);

  final GetDetailNoti _self;
  final $Res Function(GetDetailNoti) _then;

/// Create a copy of NotiEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(GetDetailNoti(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class ReadNoti implements NotiEvent {
  const ReadNoti({required this.id});
  

 final  int id;

/// Create a copy of NotiEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReadNotiCopyWith<ReadNoti> get copyWith => _$ReadNotiCopyWithImpl<ReadNoti>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReadNoti&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'NotiEvent.readNoti(id: $id)';
}


}

/// @nodoc
abstract mixin class $ReadNotiCopyWith<$Res> implements $NotiEventCopyWith<$Res> {
  factory $ReadNotiCopyWith(ReadNoti value, $Res Function(ReadNoti) _then) = _$ReadNotiCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$ReadNotiCopyWithImpl<$Res>
    implements $ReadNotiCopyWith<$Res> {
  _$ReadNotiCopyWithImpl(this._self, this._then);

  final ReadNoti _self;
  final $Res Function(ReadNoti) _then;

/// Create a copy of NotiEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(ReadNoti(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class DeleteNoti implements NotiEvent {
  const DeleteNoti({required this.id});
  

 final  int id;

/// Create a copy of NotiEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeleteNotiCopyWith<DeleteNoti> get copyWith => _$DeleteNotiCopyWithImpl<DeleteNoti>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeleteNoti&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'NotiEvent.deleteNoti(id: $id)';
}


}

/// @nodoc
abstract mixin class $DeleteNotiCopyWith<$Res> implements $NotiEventCopyWith<$Res> {
  factory $DeleteNotiCopyWith(DeleteNoti value, $Res Function(DeleteNoti) _then) = _$DeleteNotiCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$DeleteNotiCopyWithImpl<$Res>
    implements $DeleteNotiCopyWith<$Res> {
  _$DeleteNotiCopyWithImpl(this._self, this._then);

  final DeleteNoti _self;
  final $Res Function(DeleteNoti) _then;

/// Create a copy of NotiEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(DeleteNoti(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
