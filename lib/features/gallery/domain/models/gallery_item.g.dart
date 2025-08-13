// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gallery_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BaseGalleryItem _$BaseGalleryItemFromJson(Map<String, dynamic> json) =>
    _BaseGalleryItem(
      assetId: json['asset_id'] as String,
      displayName: json['display_name'] as String,
      url: json['url'] as String,
      width: (json['width'] as num).toInt(),
      height: (json['height'] as num).toInt(),
      format: json['format'] as String,
      sizeInBytes: (json['bytes'] as num).toInt(),
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$BaseGalleryItemToJson(_BaseGalleryItem instance) =>
    <String, dynamic>{
      'asset_id': instance.assetId,
      'display_name': instance.displayName,
      'url': instance.url,
      'width': instance.width,
      'height': instance.height,
      'format': instance.format,
      'bytes': instance.sizeInBytes,
      'created_at': instance.createdAt.toIso8601String(),
    };
