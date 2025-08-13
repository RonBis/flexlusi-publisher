// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'turso_gallery_api.dart';

// **************************************************************************
// ChopperGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
final class _$TursoGalleryApiService extends TursoGalleryApiService {
  _$TursoGalleryApiService([ChopperClient? client]) {
    if (client == null) return;
    this.client = client;
  }

  @override
  final Type definitionType = TursoGalleryApiService;

  @override
  Future<Response<GetGalleryItemCountResponse>> getGalleryItemCount(
    GetGalleryItemCountRequest request,
  ) {
    final Uri $url = Uri.parse('/v2/pipeline');
    final $body = request;
    final Request $request = Request('POST', $url, client.baseUrl, body: $body);
    return client
        .send<GetGalleryItemCountResponse, GetGalleryItemCountResponse>(
          $request,
        );
  }

  @override
  Future<Response<GetGalleryItemsResponse>> getGalleryImages(
    GetGalleryImagesRequest request,
  ) {
    final Uri $url = Uri.parse('/v2/pipeline');
    final $body = request;
    final Request $request = Request('POST', $url, client.baseUrl, body: $body);
    return client.send<GetGalleryItemsResponse, GetGalleryItemsResponse>(
      $request,
    );
  }

  @override
  Future<Response<UploadGalleryItemResponse>> uploadImage(
    UploadGalleryItemRequest request,
  ) {
    final Uri $url = Uri.parse('/v2/pipeline');
    final $body = request;
    final Request $request = Request('POST', $url, client.baseUrl, body: $body);
    return client.send<UploadGalleryItemResponse, UploadGalleryItemResponse>(
      $request,
    );
  }
}
