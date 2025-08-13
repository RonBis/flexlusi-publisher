// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'gallery_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BaseGalleryItem {

@JsonKey(name: 'asset_id') String get assetId;@JsonKey(name: 'display_name') String get displayName; String get url; int get width; int get height; String get format;@JsonKey(name: 'bytes') int get sizeInBytes;@JsonKey(name: 'created_at') DateTime get createdAt;
/// Create a copy of BaseGalleryItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BaseGalleryItemCopyWith<BaseGalleryItem> get copyWith => _$BaseGalleryItemCopyWithImpl<BaseGalleryItem>(this as BaseGalleryItem, _$identity);

  /// Serializes this BaseGalleryItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BaseGalleryItem&&(identical(other.assetId, assetId) || other.assetId == assetId)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.url, url) || other.url == url)&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height)&&(identical(other.format, format) || other.format == format)&&(identical(other.sizeInBytes, sizeInBytes) || other.sizeInBytes == sizeInBytes)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,assetId,displayName,url,width,height,format,sizeInBytes,createdAt);

@override
String toString() {
  return 'BaseGalleryItem(assetId: $assetId, displayName: $displayName, url: $url, width: $width, height: $height, format: $format, sizeInBytes: $sizeInBytes, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $BaseGalleryItemCopyWith<$Res>  {
  factory $BaseGalleryItemCopyWith(BaseGalleryItem value, $Res Function(BaseGalleryItem) _then) = _$BaseGalleryItemCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'asset_id') String assetId,@JsonKey(name: 'display_name') String displayName, String url, int width, int height, String format,@JsonKey(name: 'bytes') int sizeInBytes,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class _$BaseGalleryItemCopyWithImpl<$Res>
    implements $BaseGalleryItemCopyWith<$Res> {
  _$BaseGalleryItemCopyWithImpl(this._self, this._then);

  final BaseGalleryItem _self;
  final $Res Function(BaseGalleryItem) _then;

/// Create a copy of BaseGalleryItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? assetId = null,Object? displayName = null,Object? url = null,Object? width = null,Object? height = null,Object? format = null,Object? sizeInBytes = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
assetId: null == assetId ? _self.assetId : assetId // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,width: null == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as int,height: null == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as int,format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String,sizeInBytes: null == sizeInBytes ? _self.sizeInBytes : sizeInBytes // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [BaseGalleryItem].
extension BaseGalleryItemPatterns on BaseGalleryItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BaseGalleryItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BaseGalleryItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BaseGalleryItem value)  $default,){
final _that = this;
switch (_that) {
case _BaseGalleryItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BaseGalleryItem value)?  $default,){
final _that = this;
switch (_that) {
case _BaseGalleryItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'asset_id')  String assetId, @JsonKey(name: 'display_name')  String displayName,  String url,  int width,  int height,  String format, @JsonKey(name: 'bytes')  int sizeInBytes, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BaseGalleryItem() when $default != null:
return $default(_that.assetId,_that.displayName,_that.url,_that.width,_that.height,_that.format,_that.sizeInBytes,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'asset_id')  String assetId, @JsonKey(name: 'display_name')  String displayName,  String url,  int width,  int height,  String format, @JsonKey(name: 'bytes')  int sizeInBytes, @JsonKey(name: 'created_at')  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _BaseGalleryItem():
return $default(_that.assetId,_that.displayName,_that.url,_that.width,_that.height,_that.format,_that.sizeInBytes,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'asset_id')  String assetId, @JsonKey(name: 'display_name')  String displayName,  String url,  int width,  int height,  String format, @JsonKey(name: 'bytes')  int sizeInBytes, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _BaseGalleryItem() when $default != null:
return $default(_that.assetId,_that.displayName,_that.url,_that.width,_that.height,_that.format,_that.sizeInBytes,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BaseGalleryItem implements BaseGalleryItem {
  const _BaseGalleryItem({@JsonKey(name: 'asset_id') required this.assetId, @JsonKey(name: 'display_name') required this.displayName, required this.url, required this.width, required this.height, required this.format, @JsonKey(name: 'bytes') required this.sizeInBytes, @JsonKey(name: 'created_at') required this.createdAt});
  factory _BaseGalleryItem.fromJson(Map<String, dynamic> json) => _$BaseGalleryItemFromJson(json);

@override@JsonKey(name: 'asset_id') final  String assetId;
@override@JsonKey(name: 'display_name') final  String displayName;
@override final  String url;
@override final  int width;
@override final  int height;
@override final  String format;
@override@JsonKey(name: 'bytes') final  int sizeInBytes;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;

/// Create a copy of BaseGalleryItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BaseGalleryItemCopyWith<_BaseGalleryItem> get copyWith => __$BaseGalleryItemCopyWithImpl<_BaseGalleryItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BaseGalleryItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BaseGalleryItem&&(identical(other.assetId, assetId) || other.assetId == assetId)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.url, url) || other.url == url)&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height)&&(identical(other.format, format) || other.format == format)&&(identical(other.sizeInBytes, sizeInBytes) || other.sizeInBytes == sizeInBytes)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,assetId,displayName,url,width,height,format,sizeInBytes,createdAt);

@override
String toString() {
  return 'BaseGalleryItem(assetId: $assetId, displayName: $displayName, url: $url, width: $width, height: $height, format: $format, sizeInBytes: $sizeInBytes, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$BaseGalleryItemCopyWith<$Res> implements $BaseGalleryItemCopyWith<$Res> {
  factory _$BaseGalleryItemCopyWith(_BaseGalleryItem value, $Res Function(_BaseGalleryItem) _then) = __$BaseGalleryItemCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'asset_id') String assetId,@JsonKey(name: 'display_name') String displayName, String url, int width, int height, String format,@JsonKey(name: 'bytes') int sizeInBytes,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class __$BaseGalleryItemCopyWithImpl<$Res>
    implements _$BaseGalleryItemCopyWith<$Res> {
  __$BaseGalleryItemCopyWithImpl(this._self, this._then);

  final _BaseGalleryItem _self;
  final $Res Function(_BaseGalleryItem) _then;

/// Create a copy of BaseGalleryItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? assetId = null,Object? displayName = null,Object? url = null,Object? width = null,Object? height = null,Object? format = null,Object? sizeInBytes = null,Object? createdAt = null,}) {
  return _then(_BaseGalleryItem(
assetId: null == assetId ? _self.assetId : assetId // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,width: null == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as int,height: null == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as int,format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String,sizeInBytes: null == sizeInBytes ? _self.sizeInBytes : sizeInBytes // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
