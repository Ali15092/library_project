import 'package:library_project/helper/Api.dart';
import 'package:library_project/constants/links.dart';
import 'package:library_project/models/user.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class Login {

  Future<dynamic>login({required String phone,required String password})async{
      
    Map<String, dynamic> data = await Api().post(
      url: "${Links.baseUrl}/",
      body: {
        'phone': phone,
        'password': password,
      },
    );
        await const FlutterSecureStorage()
        .write(key: 'token', value: data['token']);

    return User.fromJson(data);
  
  }
}

//final token = await const FlutterSecureStorage().read(key: 'token');