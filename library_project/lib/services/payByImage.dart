import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:library_project/constants/links.dart';
import 'package:library_project/helper/Api.dart';

class Paybyimage {
  Future<void> payOrder(int orderId, String imagePath) async {
  final token = await const FlutterSecureStorage().read(key: 'token');

  await Api().postImage(
    url: '${Links.baseUrl}/orders/$orderId/payment',
    field: 'image',
    filePath: imagePath,
    token: token,
  );
}
}