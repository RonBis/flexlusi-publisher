import 'package:chopper/chopper.dart';
import 'package:http/http.dart' show MultipartFile;
import 'package:publisher/features/gallery/exports.dart';

part 'cloudinary_gallery_api.chopper.dart';

const _uploadPreset = 'gallery_upload';

@ChopperApi()
abstract class CloudinaryAdminApiService extends ChopperService {
  static CloudinaryAdminApiService create([ChopperClient? client]) =>
      _$CloudinaryAdminApiService(client);

  static List converters = [CloudinaryGalleryItem.fromJson];

  // @GET(path: '/resources/by_asset_folder?asset_folder=gallery&max_results=20')
  // Future<Response<GetGalleryItemsResponse>> getGalleryItems();

  @POST(path: '/upload')
  @multipart
  Future<Response<CloudinaryGalleryItem>> uploadImage(
    @PartFile() MultipartFile image, {
    @Part('upload_preset') String uploadPreset = _uploadPreset,
    @Part('context') String? metadata,
  });
}
