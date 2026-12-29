import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:library_project/helper/api_exception.dart';

class Api {
  Map<String, String> _headers(String? token) => {
        'Accept': 'application/json',
        if (token != null) 'Authorization': 'Bearer $token',
      };

  dynamic _handle(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return response.body.isEmpty ? null : jsonDecode(response.body);
    }
    String message = 'Error ${response.statusCode}';
    try {
      message = jsonDecode(response.body)['message'] ?? message;
    } catch (_) {}
    throw ApiException(message);
  }

  Future<dynamic> _send(Future<http.Response> Function() request) async {
    try {
      return _handle(await request().timeout(const Duration(seconds: 20)));
    } on TimeoutException {
      throw ApiException('The server took too long to respond');
    } on http.ClientException {
      throw ApiException('Cannot connect to the server');
    }
  }

  Future<dynamic> get({required String url, String? token}) =>
      _send(() => http.get(Uri.parse(url), headers: _headers(token)));

  Future<dynamic> post(
          {required String url, required dynamic body, String? token}) =>
      _send(() =>
          http.post(Uri.parse(url), body: body, headers: _headers(token)));

  Future<dynamic> put(
          {required String url, required dynamic body, String? token}) =>
      _send(() =>
          http.put(Uri.parse(url), body: body, headers: _headers(token)));

  Future<dynamic> postJson({
    required String url,
    required Map<String, dynamic> body,
    String? token,
  }) =>
      _send(() => http.post(
            Uri.parse(url),
            headers: {..._headers(token), 'Content-Type': 'application/json'},
            body: jsonEncode(body),
          ));

  Future<dynamic> postImage({
    required String url,
    required String field,
    required String filePath,
    String? token,
  }) =>
      _send(() async {
        final request = http.MultipartRequest('POST', Uri.parse(url));
        request.headers.addAll(_headers(token));
        request.files.add(await http.MultipartFile.fromPath(field, filePath));
        return http.Response.fromStream(await request.send());
      });
}