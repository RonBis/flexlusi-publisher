// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'gallery_item.freezed.dart';
part 'gallery_item.g.dart';

@freezed
abstract class BaseGalleryItem with _$BaseGalleryItem {
  const factory BaseGalleryItem({
    @JsonKey(name: 'asset_id') required String assetId,
    @JsonKey(name: 'display_name') required String displayName,
    required String url,
    required int width,
    required int height,
    required String format,
    @JsonKey(name: 'bytes') required int sizeInBytes,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _BaseGalleryItem;

  factory BaseGalleryItem.fromJson(Map<String, dynamic> json) => _$BaseGalleryItemFromJson(json);
}

class GalleryItem {
  final BaseGalleryItem galleryItem;
  final int photoIndex;

  const GalleryItem({required this.galleryItem, required this.photoIndex});

  factory GalleryItem.fromJson(Map<String, dynamic> json) =>
      GalleryItem(galleryItem: BaseGalleryItem.fromJson(json), photoIndex: json['photo_index']);
}

class CloudinaryGalleryItem {
  final BaseGalleryItem galleryItem;
  final String publicId;

  const CloudinaryGalleryItem({required this.galleryItem, required this.publicId});

  factory CloudinaryGalleryItem.fromJson(Map<String, dynamic> json) =>
      CloudinaryGalleryItem(galleryItem: BaseGalleryItem.fromJson(json), publicId: json['public_id']);

  GalleryItem toGalleryItem(int photoIndex) => GalleryItem(galleryItem: galleryItem, photoIndex: photoIndex);
}
