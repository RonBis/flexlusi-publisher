// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'turso_gallery_api.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetGalleryItemCountRequest _$GetGalleryItemCountRequestFromJson(
  Map<String, dynamic> json,
) => GetGalleryItemCountRequest();

GetGalleryImagesRequest _$GetGalleryImagesRequestFromJson(
  Map<String, dynamic> json,
) => GetGalleryImagesRequest(
  from: (json['from'] as num).toInt(),
  limit: (json['limit'] as num).toInt(),
);

UploadGalleryItemRequest _$UploadGalleryItemRequestFromJson(
  Map<String, dynamic> json,
) => UploadGalleryItemRequest(
  item: CloudinaryGalleryItem.fromJson(json['item'] as Map<String, dynamic>),
);
