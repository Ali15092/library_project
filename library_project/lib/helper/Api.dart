import 'dart:convert';
import 'package:http/http.dart' as http;

class Api {
  Map<String, String> _headers(String? token) => {
        'Accept': 'application/json',
        if (token != null) 'Authorization': 'Bearer $token',
      };

  dynamic _handle(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return jsonDecode(response.body);
    }
    throw Exception('Error ${response.statusCode}: ${response.body}');
  }

  Future<dynamic> get({required String url, String? token}) async {
    return _handle(await http.get(Uri.parse(url), headers: _headers(token)));
  }

  Future<dynamic> post(
      {required String url, required dynamic body, String? token}) async {
    return _handle(await http.post(Uri.parse(url),
        body: body, headers: _headers(token)));
  }

  Future<dynamic> put(
      {required String url, required dynamic body, String? token}) async {
    return _handle(await http.put(Uri.parse(url),
        body: body, headers: _headers(token)));
  }

Future<dynamic> postImage({
  required String url,
  required String field,
  required String filePath,
  String? token,
}) async {
  final request = http.MultipartRequest('POST', Uri.parse(url));
  request.headers.addAll(_headers(token));
  request.files.add(await http.MultipartFile.fromPath(field, filePath));

  final response = await http.Response.fromStream(await request.send());
  return _handle(response);
}

Future<dynamic> postJson({
  required String url,
  required Map<String, dynamic> body,
  String? token,
}) async {
  final response = await http.post(
    Uri.parse(url),
    headers: {
      ..._headers(token),
      'Content-Type': 'application/json',
    },
    body: jsonEncode(body),
  );
  return _handle(response);
}
}
