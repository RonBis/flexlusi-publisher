import 'dart:async';
import 'dart:convert';

import 'package:chopper/chopper.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:publisher/features/gallery/exports.dart';

import 'response_converter.dart';

final _cloudName = dotenv.env['PUBLIC_CLOUDINARY_CLOUD_NAME'];
final _apiKey = dotenv.env['PUBLIC_CLOUDINARY_API_KEY'];
final _apiSecret = dotenv.env['CLOUDINARY_API_SECRET'];

class CloudinaryAdminApiClient {
  late final ChopperClient client;

  final _converter = JsonSerializableConverter([...CloudinaryAdminApiService.converters]);

  CloudinaryAdminApiClient() {
    client = ChopperClient(
      baseUrl: Uri.parse('https://api.cloudinary.com/v1_1/$_cloudName'),
      interceptors: [CloudinaryAdminApiAuthInterceptor()],
      services: [CloudinaryAdminApiService.create()],
      converter: _converter,
    );
  }
}

class CloudinaryAdminApiAuthInterceptor implements Interceptor {
  final credentials = base64Encode(utf8.encode('$_apiKey:$_apiSecret'));

  @override
  FutureOr<Response<BodyType>> intercept<BodyType>(Chain<BodyType> chain) {
    final request = applyHeader(chain.request, 'Authorization', 'Basic $credentials');
    return chain.proceed(request);
  }
}
