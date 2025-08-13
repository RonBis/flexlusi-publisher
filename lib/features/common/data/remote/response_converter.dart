import 'dart:async';

import 'package:chopper/chopper.dart';
import 'package:json_annotation/json_annotation.dart' show JsonSerializable;

part 'response_converter.g.dart';

////////////////////////////////////////////////////////////////////
/*                         JSON Converter                         */
////////////////////////////////////////////////////////////////////
typedef JsonFactory<T> = T Function(Map<String, dynamic> json);

class JsonSerializableConverter extends JsonConverter {
  final List<JsonFactory> factories;

  const JsonSerializableConverter(this.factories);

  T? _decodeMap<T>(Map<String, dynamic> values) {
    /// Get jsonFactory using Type parameters
    /// if not found or invalid, throw error or return null
    final jsonFactory = factories.firstWhere(
          (factory) => factory is JsonFactory<T>,
      orElse: () => throw Exception('JsonFactory not found for type $T'),
    );

    return jsonFactory(values);
  }

  List<T> _decodeList<T>(Iterable values) => values.where((v) => v != null).map<T>((v) => _decode<T>(v)).toList();

  dynamic _decode<T>(dynamic entity) {
    if (entity is Iterable) return _decodeList<T>(entity as List);

    if (entity is Map) return _decodeMap<T>(entity as Map<String, dynamic>);

    return entity;
  }

  @override
  FutureOr<Response<ResultType>> convertResponse<ResultType, Item>(Response response) async {
    final contentType = response.headers['content-type'] ?? '';
    if (!contentType.contains('application/json')) {
      throw FormatException('Invalid response format: expected JSON, got $contentType');
    }

    // use [JsonConverter] to decode json
    final jsonRes = await super.convertResponse(response);
    return jsonRes.copyWith<ResultType>(body: _decode<Item>(jsonRes.body));
  }

  @override
  // all objects should implements toJson method
  // ignore: unnecessary_overrides
  Request convertRequest(Request request) => super.convertRequest(request);

  @override
  FutureOr<Response> convertError<ResultType, Item>(Response response) async {
    // use [JsonConverter] to decode json
    final jsonRes = await super.convertError(response);
    try {
      final error = ResourceError.fromJsonFactory(jsonRes.body);
      return jsonRes.copyWith<ResourceError>(body: error);
    } catch (e) {
      return jsonRes.copyWith(body: ResourceError(error: 'Error parsing error body'));
    }
  }
}

@JsonSerializable(createToJson: false)
class ResourceError {
  final String error;

  const ResourceError({required this.error});

  static const fromJsonFactory = _$ResourceErrorFromJson;

  @override
  toString() => 'ResourceError(error: $error)';
}
