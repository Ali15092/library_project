import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:library_project/constants/links.dart';
import 'package:library_project/helper/Api.dart';

class AddBooktoFavorite {

    Future<dynamic>addBookToFavorite({required String Book_id})async{
    final token = await const FlutterSecureStorage().read(key: 'token');

    Map<String, dynamic> data = await Api().post(
      url: "${Links.baseUrl}/favorites",
      token: token,

      body: {
        'book_id':Book_id
      },
    );

    return ;
  
  }
}