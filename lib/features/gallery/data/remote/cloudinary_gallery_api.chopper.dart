// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cloudinary_gallery_api.dart';

// **************************************************************************
// ChopperGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
final class _$CloudinaryAdminApiService extends CloudinaryAdminApiService {
  _$CloudinaryAdminApiService([ChopperClient? client]) {
    if (client == null) return;
    this.client = client;
  }

  @override
  final Type definitionType = CloudinaryAdminApiService;

  @override
  Future<Response<CloudinaryGalleryItem>> uploadImage(
    MultipartFile image, {
    String uploadPreset = _uploadPreset,
    String? metadata,
  }) {
    final Uri $url = Uri.parse('/upload');
    final List<PartValue> $parts = <PartValue>[
      PartValue<String>('upload_preset', uploadPreset),
      PartValue<String?>('context', metadata),
      PartValueFile<MultipartFile>('image', image),
    ];
    final Request $request = Request(
      'POST',
      $url,
      client.baseUrl,
      parts: $parts,
      multipart: true,
    );
    return client.send<CloudinaryGalleryItem, CloudinaryGalleryItem>($request);
  }
}
