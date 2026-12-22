import 'package:library_project/helper/Api.dart';
import 'package:library_project/models/user.dart';
import 'package:library_project/constants/links.dart';


class Signin {

  Future<dynamic>login({required String phone,required String password,required String name})async{
      
    Map<String, dynamic> data = await Api().post(
      url: Links.baseUrl,
      body: {
        'name':name,
        'phone': phone,
        'password': password,
      },
    );
    return User.fromJson(data);
  
  }
}