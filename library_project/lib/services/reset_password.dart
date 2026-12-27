import 'package:library_project/constants/links.dart';
import 'package:library_project/helper/Api.dart';

class ResetPassword {
  Future<void> resetPassword({
  required String phone,
  required String resetToken,
  required String password,
}) async {
  await Api().post(
    url: '${Links.baseUrl}/resetPassword',
    body: {
      'phone': phone,
      'token': resetToken,
      'password': password,
    },
  );
}
}