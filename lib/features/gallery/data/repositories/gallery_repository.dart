import 'dart:developer';
import 'dart:io';

import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:http/http.dart' show MultipartFile;
import 'package:path/path.dart' as path;
import 'package:publisher/features/common/exports.dart';
import 'package:publisher/features/gallery/exports.dart';
import 'package:publisher/utils/exports.dart';

class GalleryRepositoryImpl implements GalleryRepository {
  final TursoGalleryApiService _tursoGalleryApiService;
  final CloudinaryAdminApiService _cloudinaryAdminApiService;

  const GalleryRepositoryImpl({
    required TursoGalleryApiService tursoGalleryApiService,
    required CloudinaryAdminApiService cloudinaryAdminApiService,
  }) : _tursoGalleryApiService = tursoGalleryApiService,
       _cloudinaryAdminApiService = cloudinaryAdminApiService;

  @override
  Future<Result<int, GetGalleryItemCountException>> getGalleryItemCount() async {
    try {
      final response = await _tursoGalleryApiService.getGalleryItemCount(
        GetGalleryItemCountRequest(),
      );
      if (response.isSuccessful && response.body != null) {
        return Success(response.body!.count);
      } else {
        final error = response.errorWhereType<ResourceError>();
        throw GetGalleryItemCountException(message: error?.error);
      }
    } on GetGalleryItemCountException catch (e) {
      return Failure(e);
    } catch (e) {
      return Failure(GetGalleryItemCountException(message: e.toString()));
    }
  }

  @override
  Future<Result<List<GalleryItem>, GetGalleryItemsException>> getGalleryItems(int from) async {
    try {
      final response = await _tursoGalleryApiService.getGalleryImages(
        GetGalleryImagesRequest(from: from, limit: 20),
      );
      if (response.isSuccessful && response.body != null) {
        return Success(response.body!.images);
      } else {
        final error = response.errorWhereType<ResourceError>();
        throw GetGalleryItemsException(message: error?.error);
      }
    } on GetGalleryItemsException catch (e) {
      return Failure(e);
    } catch (e) {
      return Failure(GetGalleryItemsException(message: e.toString()));
    }
  }

  @override
  Future<Result<GalleryItem, UploadGalleryItemException>> uploadImage(
    String imagePath, {
    String caption = '',
  }) async {
    // compress image
    final compressedImagePath = await _compressImage(imagePath);

    try {
      // upload image to cloudinary
      final response = await _cloudinaryAdminApiService.uploadImage(
        await MultipartFile.fromPath('file', compressedImagePath),
        metadata: 'caption=$caption',
      );
      if (!response.isSuccessful || response.body == null) {
        final error = response.errorWhereType<ResourceError>();
        throw UploadGalleryItemException(message: error?.error);
      }

      // add image entry to turso database
      final uploadedGalleryItem = response.body!;
      final response2 = await _tursoGalleryApiService.uploadImage(
        UploadGalleryItemRequest(item: uploadedGalleryItem),
      );
      if (!response2.isSuccessful || response2.body == null) {
        final error = response.errorWhereType<ResourceError>();
        throw UploadGalleryItemException(message: error?.error);
      } else {
        return Success(uploadedGalleryItem.toGalleryItem(0));
      }
    } on UploadGalleryItemException catch (e) {
      return Failure(e);
    } catch (e) {
      return Failure(UploadGalleryItemException(message: e.toString()));
    } finally {
      if (compressedImagePath != imagePath) {
        await File(compressedImagePath).delete();
      }
    }
  }

  /// Try compressing the image to `webp` format before uploading.
  /// If exception occurs, then just compress to `jpeg`.
  Future<String> _compressImage(String imagePath) async {
    final imageBytes = await File(imagePath).readAsBytes();

    List<int> result;
    String resultFileExtension;
    try {
      result = await FlutterImageCompress.compressWithList(
        imageBytes,
        quality: 80,
        format: CompressFormat.webp,
      );
      resultFileExtension = '.webp';
      if (result.isEmpty) {
        throw UnsupportedError('Compression returned null');
      }
    } on UnsupportedError catch (e) {
      result = await FlutterImageCompress.compressWithList(
        imageBytes,
        quality: 85,
        format: CompressFormat.jpeg,
      );
      resultFileExtension = '.jpeg';
      log('Returning compressed jpeg because of following error:\n$e');
    }

    if (result.isNotEmpty) {
      // check original image size with compressed image size
      final originalSize = imageBytes.length;
      final compressedSize = result.length;
      if (compressedSize >= originalSize) {
        // don't overwrite image
        return imagePath;
      }

      // write compressed image to disk
      await File(imagePath).writeAsBytes(result);
      path.setExtension(imagePath, resultFileExtension);
    }
    return imagePath;
  }
}
