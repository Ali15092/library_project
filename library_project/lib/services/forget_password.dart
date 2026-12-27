import 'package:library_project/constants/links.dart';
import 'package:library_project/helper/Api.dart';

class PasswordService {
  Future<void> sendCode({required String phone}) async {
    await Api().post(
      url: '${Links.baseUrl}/forgetPassword',
      body: {'phone': phone},
    );
  }
}