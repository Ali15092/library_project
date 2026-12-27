import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:library_project/constants/links.dart';
import 'package:library_project/helper/Api.dart';

class OrderService {
  Future<void> createOrder(Map<int, DateTime> items) async {
  final token = await const FlutterSecureStorage().read(key: 'token');

  await Api().postJson(
    url: '${Links.baseUrl}/orders',
    token: token,
    body: {
      'items': items.entries
          .map((e) => {
                'book_id': e.key,
                'return_date':
                    e.value.toIso8601String().split('T').first.replaceAll('-', '/'),
              })
          .toList(),
    },
  );
}
}