import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

class CapturedRequest {
  const CapturedRequest({
    required this.method,
    required this.path,
    required this.data,
  });

  final String method;
  final String path;
  final Object? data;
}

class FakeDioResponse {
  const FakeDioResponse({required this.statusCode, this.body});

  final int statusCode;
  final Object? body;
}

class FakeDioAdapter implements HttpClientAdapter {
  FakeDioAdapter(this._responses);

  final Map<String, FakeDioResponse> _responses;
  final requests = <CapturedRequest>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(
      CapturedRequest(
        method: options.method,
        path: options.path,
        data: options.data,
      ),
    );

    final response = _responses['${options.method} ${options.path}'];
    if (response == null) {
      return ResponseBody.fromString('Not found', 404);
    }

    final responseBody = response.body;
    final body = responseBody == null
        ? ''
        : responseBody is String
        ? responseBody
        : jsonEncode(responseBody);

    return ResponseBody.fromString(
      body,
      response.statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

Dio buildTestDio(FakeDioAdapter adapter) {
  final dio = Dio(BaseOptions(baseUrl: 'https://example.test'));
  dio.httpClientAdapter = adapter;
  return dio;
}
