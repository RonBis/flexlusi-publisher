import 'package:publisher/features/gallery/exports.dart';
import 'package:publisher/utils/exports.dart';

abstract class GalleryRepository {
  /// Returns the total number of [GalleryItem]s.
  Future<Result<int, GetGalleryItemCountException>> getGalleryItemCount();

  /// Returns a list of [GalleryItem]s.
  Future<Result<List<GalleryItem>, GetGalleryItemsException>> getGalleryItems(int from);

  /// Returns a [GalleryItem]
  Future<Result<GalleryItem, UploadGalleryItemException>> uploadImage(
    String imagePath, {
    String caption = '',
  });
}

class GetGalleryItemCountException implements Exception {
  final String message;

  const GetGalleryItemCountException({String? message})
    : message = message ?? 'Something went wrong while fetching gallery item count';
}

class GetGalleryItemsException implements Exception {
  final String message;

  const GetGalleryItemsException({String? message})
    : message = message ?? 'Something went wrong while fetching gallery items';
}

class UploadGalleryItemException implements Exception {
  final String message;

  const UploadGalleryItemException({String? message})
    : message = message ?? 'Something went wrong while uploading gallery item';
}
