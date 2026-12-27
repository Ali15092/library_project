import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:library_project/constants/links.dart';
import 'package:library_project/helper/Api.dart';
import 'package:library_project/models/book.dart';

class GetFavoriteBook {
  Future<List<Book>> getFavoriteBook() async {
    final token = await const FlutterSecureStorage().read(key: 'token');

    final List<dynamic> data = await Api().get(
      url: '${Links.baseUrl}/favorites',
      token: token,
    );

    return data.map((item) => Book.fromJson(item)).toList();
  }
}
