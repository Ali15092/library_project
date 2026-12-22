import 'dart:convert';

import 'package:http/http.dart' as http;

class Api {
  Future<dynamic> get({required String url, String? tooken = null}) async {
    Map<String, String> headers = {};
    if (tooken != null) {
      headers.addAll({'tooken': 'bear $tooken'});
    }
    http.Response response = await http.get(Uri.parse(url),headers: headers);
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('there is a problem with code ${response.statusCode}');
    }
  }

  Future<dynamic> post({
    required String url,
    required dynamic body,
    String? tooken = null,
  }) async {
    Map<String, String> headers = {};
    if (tooken != null) {
      headers.addAll({"Authorization": 'bearer $tooken'});
    }
    http.Response response = await http.post(
      Uri.parse(url),
      body: body,
      headers: headers,
    );
    if (response.statusCode == 200)
      return jsonDecode(response.body);
    else {
      throw Exception(
        'there is a problem with code ${response.statusCode}with body {$jsonDecode(response.body)}',
      );
    }
  }

  Future<dynamic> put({
    required String url,
    required dynamic body,
    String? tooken = null,
  }) async {
    Map<String, String> headers = {};

    if (tooken != null) {
      headers.addAll({"Authorization": 'bearer $tooken'});
    }
    http.Response response = await http.post(
      Uri.parse(url),
      body: body,
      headers: headers,
    );
    if (response.statusCode == 200)
      return jsonDecode(response.body);
    else {
      throw Exception(
        'there is a problem with code ${response.statusCode}with body {$jsonDecode(response.body)}',
      );
    }
  }
}
