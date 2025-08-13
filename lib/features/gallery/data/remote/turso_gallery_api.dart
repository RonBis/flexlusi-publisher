import 'package:chopper/chopper.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:publisher/features/gallery/exports.dart';

part 'turso_gallery_api.chopper.dart';

part 'turso_gallery_api.g.dart';

@ChopperApi()
abstract class TursoGalleryApiService extends ChopperService {
  static TursoGalleryApiService create([ChopperClient? client]) => _$TursoGalleryApiService(client);

  static const List converters = [
    GetGalleryItemCountResponse.fromJson,
    GetGalleryItemsResponse.fromJson,
    UploadGalleryItemResponse.fromJson,
  ];

  @POST(path: '/v2/pipeline')
  Future<Response<GetGalleryItemCountResponse>> getGalleryItemCount(
    @Body() GetGalleryItemCountRequest request,
  );

  @POST(path: '/v2/pipeline')
  Future<Response<GetGalleryItemsResponse>> getGalleryImages(
    @Body() GetGalleryImagesRequest request,
  );

  @POST(path: '/v2/pipeline')
  Future<Response<UploadGalleryItemResponse>> uploadImage(@Body() UploadGalleryItemRequest request);
}

@JsonSerializable(createToJson: false)
class GetGalleryItemCountRequest {
  const GetGalleryItemCountRequest();

  static const fromJsonFactory = _$GetGalleryItemCountRequestFromJson;

  Map<String, dynamic> toJson() => {
    'requests': [
      {
        'type': 'execute',
        'stmt': {'sql': 'SELECT COUNT(*) FROM gallery'},
      },
      {'type': 'close'},
    ],
  };
}

class GetGalleryItemCountResponse {
  final int count;

  const GetGalleryItemCountResponse({required this.count});

  factory GetGalleryItemCountResponse.fromJson(Map<String, dynamic> json) =>
      GetGalleryItemCountResponse(
        count: int.parse(json['results'][0]['response']['result']['rows'][0][0]['value']),
      );
}

@JsonSerializable(createToJson: false)
class GetGalleryImagesRequest {
  final int from;
  final int limit;

  const GetGalleryImagesRequest({required this.from, required this.limit});

  static const fromJsonFactory = _$GetGalleryImagesRequestFromJson;

  Map<String, dynamic> toJson() => {
    'requests': [
      {
        'type': 'execute',
        'stmt': {
          'sql':
              'SELECT asset_id, photo_index, display_name, url, width, height, format, size, created_at '
              'FROM gallery WHERE photo_index BETWEEN ${from - limit} AND $from ORDER BY photo_index DESC',
        },
      },
      {'type': 'close'},
    ],
  };
}

class GetGalleryItemsResponse {
  final List<GalleryItem> images;

  const GetGalleryItemsResponse({required this.images});

  factory GetGalleryItemsResponse.fromJson(Map<String, dynamic> json) => GetGalleryItemsResponse(
    images: (json['results'][0]['response']['result']['rows'] as List)
        .map(
          (e) => GalleryItem(
            photoIndex: int.parse(e[1]['value']),
            galleryItem: BaseGalleryItem(
              assetId: e[0]['value'],
              displayName: e[2]['value'],
              url: e[3]['value'],
              width: int.parse(e[4]['value']),
              height: int.parse(e[5]['value']),
              format: e[6]['value'],
              sizeInBytes: int.parse(e[7]['value']),
              createdAt: DateTime.parse(e[8]['value']),
            ),
          ),
        )
        .toList(),
  );
}

@JsonSerializable(createToJson: false)
class UploadGalleryItemRequest {
  final CloudinaryGalleryItem item;

  const UploadGalleryItemRequest({required this.item});

  static const fromJsonFactory = _$UploadGalleryItemRequestFromJson;

  Map<String, dynamic> toJson() {
    final galleryItem = item.galleryItem;
    return {
      'requests': [
        {
          'type': 'execute',
          'stmt': {
            'sql':
                '''
              insert into gallery (
                photo_index,
                asset_id,
                public_id,
                format,
                size,
                width,
                height,
                display_name,
                url,
                created_at,
                updated_at
              ) values (
                (SELECT COALESCE(MAX(photo_index), 0) + 1 FROM gallery),
                '${galleryItem.assetId}',
                '${item.publicId}',
                '${galleryItem.format}',
                ${galleryItem.sizeInBytes},
                ${galleryItem.width},
                ${galleryItem.height},
                '${galleryItem.displayName}',
                '${galleryItem.url}',
                '${galleryItem.createdAt.toIso8601String()}',
                '${galleryItem.createdAt.toIso8601String()}'
              ) ''',
          },
        },
        {'type': 'close'},
      ],
    };
  }
}

class UploadGalleryItemResponse {
  const UploadGalleryItemResponse();

  factory UploadGalleryItemResponse.fromJson(Map<String, dynamic> json) => const UploadGalleryItemResponse();
}
