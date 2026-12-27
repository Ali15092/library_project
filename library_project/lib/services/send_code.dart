import 'package:library_project/constants/links.dart';
import 'package:library_project/helper/Api.dart';

class SendCode {
  Future<dynamic> verifyCode({
  required String phone,
  required String otp,
}) async {
  return await Api().post(
    url: '${Links.baseUrl}/forgetPassword/sendCode',
    body: {'phone': phone, 'otp': otp},
  );
}
}