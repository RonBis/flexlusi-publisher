// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'gallery_viewmodel.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GalleryItemsState implements DiagnosticableTreeMixin {

 List<GalleryItem> get items; int get lastItemIndex; bool get isLoading; bool get isError; String get errorMessage;
/// Create a copy of GalleryItemsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GalleryItemsStateCopyWith<GalleryItemsState> get copyWith => _$GalleryItemsStateCopyWithImpl<GalleryItemsState>(this as GalleryItemsState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'GalleryItemsState'))
    ..add(DiagnosticsProperty('items', items))..add(DiagnosticsProperty('lastItemIndex', lastItemIndex))..add(DiagnosticsProperty('isLoading', isLoading))..add(DiagnosticsProperty('isError', isError))..add(DiagnosticsProperty('errorMessage', errorMessage));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GalleryItemsState&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.lastItemIndex, lastItemIndex) || other.lastItemIndex == lastItemIndex)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isError, isError) || other.isError == isError)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),lastItemIndex,isLoading,isError,errorMessage);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'GalleryItemsState(items: $items, lastItemIndex: $lastItemIndex, isLoading: $isLoading, isError: $isError, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $GalleryItemsStateCopyWith<$Res>  {
  factory $GalleryItemsStateCopyWith(GalleryItemsState value, $Res Function(GalleryItemsState) _then) = _$GalleryItemsStateCopyWithImpl;
@useResult
$Res call({
 List<GalleryItem> items, int lastItemIndex, bool isLoading, bool isError, String errorMessage
});




}
/// @nodoc
class _$GalleryItemsStateCopyWithImpl<$Res>
    implements $GalleryItemsStateCopyWith<$Res> {
  _$GalleryItemsStateCopyWithImpl(this._self, this._then);

  final GalleryItemsState _self;
  final $Res Function(GalleryItemsState) _then;

/// Create a copy of GalleryItemsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? lastItemIndex = null,Object? isLoading = null,Object? isError = null,Object? errorMessage = null,}) {
  return _then(_self.copyWith(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<GalleryItem>,lastItemIndex: null == lastItemIndex ? _self.lastItemIndex : lastItemIndex // ignore: cast_nullable_to_non_nullable
as int,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isError: null == isError ? _self.isError : isError // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: null == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [GalleryItemsState].
extension GalleryItemsStatePatterns on GalleryItemsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GalleryItemsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GalleryItemsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GalleryItemsState value)  $default,){
final _that = this;
switch (_that) {
case _GalleryItemsState():
return $default(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GalleryItemsState value)?  $default,){
final _that = this;
switch (_that) {
case _GalleryItemsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<GalleryItem> items,  int lastItemIndex,  bool isLoading,  bool isError,  String errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GalleryItemsState() when $default != null:
return $default(_that.items,_that.lastItemIndex,_that.isLoading,_that.isError,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<GalleryItem> items,  int lastItemIndex,  bool isLoading,  bool isError,  String errorMessage)  $default,) {final _that = this;
switch (_that) {
case _GalleryItemsState():
return $default(_that.items,_that.lastItemIndex,_that.isLoading,_that.isError,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<GalleryItem> items,  int lastItemIndex,  bool isLoading,  bool isError,  String errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _GalleryItemsState() when $default != null:
return $default(_that.items,_that.lastItemIndex,_that.isLoading,_that.isError,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _GalleryItemsState with DiagnosticableTreeMixin implements GalleryItemsState {
  const _GalleryItemsState({final  List<GalleryItem> items = const [], this.lastItemIndex = -1, this.isLoading = true, this.isError = false, this.errorMessage = ''}): _items = items;
  

 final  List<GalleryItem> _items;
@override@JsonKey() List<GalleryItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  int lastItemIndex;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isError;
@override@JsonKey() final  String errorMessage;

/// Create a copy of GalleryItemsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GalleryItemsStateCopyWith<_GalleryItemsState> get copyWith => __$GalleryItemsStateCopyWithImpl<_GalleryItemsState>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'GalleryItemsState'))
    ..add(DiagnosticsProperty('items', items))..add(DiagnosticsProperty('lastItemIndex', lastItemIndex))..add(DiagnosticsProperty('isLoading', isLoading))..add(DiagnosticsProperty('isError', isError))..add(DiagnosticsProperty('errorMessage', errorMessage));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GalleryItemsState&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.lastItemIndex, lastItemIndex) || other.lastItemIndex == lastItemIndex)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isError, isError) || other.isError == isError)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),lastItemIndex,isLoading,isError,errorMessage);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'GalleryItemsState(items: $items, lastItemIndex: $lastItemIndex, isLoading: $isLoading, isError: $isError, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$GalleryItemsStateCopyWith<$Res> implements $GalleryItemsStateCopyWith<$Res> {
  factory _$GalleryItemsStateCopyWith(_GalleryItemsState value, $Res Function(_GalleryItemsState) _then) = __$GalleryItemsStateCopyWithImpl;
@override @useResult
$Res call({
 List<GalleryItem> items, int lastItemIndex, bool isLoading, bool isError, String errorMessage
});




}
/// @nodoc
class __$GalleryItemsStateCopyWithImpl<$Res>
    implements _$GalleryItemsStateCopyWith<$Res> {
  __$GalleryItemsStateCopyWithImpl(this._self, this._then);

  final _GalleryItemsState _self;
  final $Res Function(_GalleryItemsState) _then;

/// Create a copy of GalleryItemsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? lastItemIndex = null,Object? isLoading = null,Object? isError = null,Object? errorMessage = null,}) {
  return _then(_GalleryItemsState(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<GalleryItem>,lastItemIndex: null == lastItemIndex ? _self.lastItemIndex : lastItemIndex // ignore: cast_nullable_to_non_nullable
as int,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isError: null == isError ? _self.isError : isError // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: null == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$PickedImagesState implements DiagnosticableTreeMixin {

 List<XFile> get images; bool get isError; bool get isUploading; String get errorMessage;
/// Create a copy of PickedImagesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PickedImagesStateCopyWith<PickedImagesState> get copyWith => _$PickedImagesStateCopyWithImpl<PickedImagesState>(this as PickedImagesState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PickedImagesState'))
    ..add(DiagnosticsProperty('images', images))..add(DiagnosticsProperty('isError', isError))..add(DiagnosticsProperty('isUploading', isUploading))..add(DiagnosticsProperty('errorMessage', errorMessage));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PickedImagesState&&const DeepCollectionEquality().equals(other.images, images)&&(identical(other.isError, isError) || other.isError == isError)&&(identical(other.isUploading, isUploading) || other.isUploading == isUploading)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(images),isError,isUploading,errorMessage);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PickedImagesState(images: $images, isError: $isError, isUploading: $isUploading, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $PickedImagesStateCopyWith<$Res>  {
  factory $PickedImagesStateCopyWith(PickedImagesState value, $Res Function(PickedImagesState) _then) = _$PickedImagesStateCopyWithImpl;
@useResult
$Res call({
 List<XFile> images, bool isError, bool isUploading, String errorMessage
});




}
/// @nodoc
class _$PickedImagesStateCopyWithImpl<$Res>
    implements $PickedImagesStateCopyWith<$Res> {
  _$PickedImagesStateCopyWithImpl(this._self, this._then);

  final PickedImagesState _self;
  final $Res Function(PickedImagesState) _then;

/// Create a copy of PickedImagesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? images = null,Object? isError = null,Object? isUploading = null,Object? errorMessage = null,}) {
  return _then(_self.copyWith(
images: null == images ? _self.images : images // ignore: cast_nullable_to_non_nullable
as List<XFile>,isError: null == isError ? _self.isError : isError // ignore: cast_nullable_to_non_nullable
as bool,isUploading: null == isUploading ? _self.isUploading : isUploading // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: null == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PickedImagesState].
extension PickedImagesStatePatterns on PickedImagesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PickedImagesState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PickedImagesState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PickedImagesState value)  $default,){
final _that = this;
switch (_that) {
case _PickedImagesState():
return $default(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PickedImagesState value)?  $default,){
final _that = this;
switch (_that) {
case _PickedImagesState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<XFile> images,  bool isError,  bool isUploading,  String errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PickedImagesState() when $default != null:
return $default(_that.images,_that.isError,_that.isUploading,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<XFile> images,  bool isError,  bool isUploading,  String errorMessage)  $default,) {final _that = this;
switch (_that) {
case _PickedImagesState():
return $default(_that.images,_that.isError,_that.isUploading,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<XFile> images,  bool isError,  bool isUploading,  String errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _PickedImagesState() when $default != null:
return $default(_that.images,_that.isError,_that.isUploading,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _PickedImagesState with DiagnosticableTreeMixin implements PickedImagesState {
  const _PickedImagesState({final  List<XFile> images = const [], this.isError = false, this.isUploading = false, this.errorMessage = ''}): _images = images;
  

 final  List<XFile> _images;
@override@JsonKey() List<XFile> get images {
  if (_images is EqualUnmodifiableListView) return _images;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_images);
}

@override@JsonKey() final  bool isError;
@override@JsonKey() final  bool isUploading;
@override@JsonKey() final  String errorMessage;

/// Create a copy of PickedImagesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PickedImagesStateCopyWith<_PickedImagesState> get copyWith => __$PickedImagesStateCopyWithImpl<_PickedImagesState>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PickedImagesState'))
    ..add(DiagnosticsProperty('images', images))..add(DiagnosticsProperty('isError', isError))..add(DiagnosticsProperty('isUploading', isUploading))..add(DiagnosticsProperty('errorMessage', errorMessage));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PickedImagesState&&const DeepCollectionEquality().equals(other._images, _images)&&(identical(other.isError, isError) || other.isError == isError)&&(identical(other.isUploading, isUploading) || other.isUploading == isUploading)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_images),isError,isUploading,errorMessage);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PickedImagesState(images: $images, isError: $isError, isUploading: $isUploading, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$PickedImagesStateCopyWith<$Res> implements $PickedImagesStateCopyWith<$Res> {
  factory _$PickedImagesStateCopyWith(_PickedImagesState value, $Res Function(_PickedImagesState) _then) = __$PickedImagesStateCopyWithImpl;
@override @useResult
$Res call({
 List<XFile> images, bool isError, bool isUploading, String errorMessage
});




}
/// @nodoc
class __$PickedImagesStateCopyWithImpl<$Res>
    implements _$PickedImagesStateCopyWith<$Res> {
  __$PickedImagesStateCopyWithImpl(this._self, this._then);

  final _PickedImagesState _self;
  final $Res Function(_PickedImagesState) _then;

/// Create a copy of PickedImagesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? images = null,Object? isError = null,Object? isUploading = null,Object? errorMessage = null,}) {
  return _then(_PickedImagesState(
images: null == images ? _self._images : images // ignore: cast_nullable_to_non_nullable
as List<XFile>,isError: null == isError ? _self.isError : isError // ignore: cast_nullable_to_non_nullable
as bool,isUploading: null == isUploading ? _self.isUploading : isUploading // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: null == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
