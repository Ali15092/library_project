import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:library_project/constants/links.dart';
import 'package:library_project/helper/Api.dart';
import 'package:library_project/models/book.dart';

class BookListService {
  Future<List<Book>> getAllBooks() async {
    final token = await const FlutterSecureStorage().read(key: 'token');

    final List<dynamic> data = await Api().get(
      url: '${Links.baseUrl}/books',
      token: token,
    );

    return data.map((item) => Book.fromJson(item)).toList();
  }


  Future<List<Book>> searchBooks(String query) async {
    final token = await const FlutterSecureStorage().read(key: 'token');

    final url = Uri.parse('${Links.baseUrl}/books/search')
        .replace(queryParameters: {'name': query});

    final List<dynamic> data = await Api().get(
      url: url.toString(),
      token: token,
    );

    return data.map((item) => Book.fromJson(item)).toList();
  }
}
