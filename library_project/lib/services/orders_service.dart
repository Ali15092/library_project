import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:library_project/constants/links.dart';
import 'package:library_project/helper/Api.dart';
import 'package:library_project/models/order.dart';

class OrdersService {
  Future<List<Order>> getOrders() async {
  final token = await const FlutterSecureStorage().read(key: 'token');

  final List<dynamic> data =
      await Api().get(url: '${Links.baseUrl}/orders', token: token);

  final List<dynamic> list =
      data.isNotEmpty && data.first is List ? data.first : data;

  return list.map((item) => Order.fromJson(item)).toList();
}

Future<void> payOrder(int orderId, String imagePath) async {
  final token = await const FlutterSecureStorage().read(key: 'token');

  await Api().postImage(
    url: '${Links.baseUrl}/orders/$orderId/payment',
    field: 'image',
    filePath: imagePath,
    token: token,
  );
}

  Future<Order> getOrderDetails(int id) async {
    final token = await const FlutterSecureStorage().read(key: 'token');

    final response = await Api().get(
      url: '${Links.baseUrl}/orders/$id',
      token: token,
    );

    return Order.fromJson(response['data'] ?? response);
  }


  Future<void> createOrder(Map<int, DateTime> items) async {
    final token = await const FlutterSecureStorage().read(key: 'token');

    await Api().postJson(
      url: '${Links.baseUrl}/orders',
      token: token,
      body: {
        'items': items.entries
            .map(
              (e) => {
                'book_id': e.key,
                'return_date': e.value
                    .toIso8601String()
                    .split('T')
                    .first
                    .replaceAll('-', '/'),
              },
            )
            .toList(),
      },
    );
  }


}
