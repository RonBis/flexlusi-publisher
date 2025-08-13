import 'dart:async';

import 'package:chopper/chopper.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:publisher/features/gallery/exports.dart';

import 'response_converter.dart';

class TursoHttpClient {
  final ChopperClient client;

  TursoHttpClient() : client = _tursoHttpClient();
}

ChopperClient _tursoHttpClient() {
  final converter = JsonSerializableConverter([...TursoGalleryApiService.converters]);

  return ChopperClient(
    baseUrl: Uri.parse('https://flexlusi-flexcampcollective.turso.io'),
    interceptors: [TursoHttpClientApiInterceptor()],
    services: [TursoGalleryApiService.create()],
    converter: converter,
    errorConverter: converter,
  );
}

class TursoHttpClientApiInterceptor implements Interceptor {
  final authToken = dotenv.env['TURSO_AUTH_TOKEN'];

  @override
  FutureOr<Response<BodyType>> intercept<BodyType>(Chain<BodyType> chain) {
    var request = applyHeader(chain.request, 'Authorization', 'Bearer $authToken');
    request = applyHeader(request, 'Content-Type', 'application/json');
    return chain.proceed(request);
  }
}
