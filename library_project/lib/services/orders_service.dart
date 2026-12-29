import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:library_project/constants/links.dart';
import 'package:library_project/helper/Api.dart';
import 'package:library_project/models/order.dart';

class OrdersService {
  Future<String?> _token() => const FlutterSecureStorage().read(key: 'token');

  Future<List<Order>> getOrders() async {
    final List<dynamic> data = await Api().get(
      url: '${Links.baseUrl}/orders',
      token: await _token(),
    );
    final List<dynamic> list = data.isNotEmpty && data.first is List
        ? data.first
        : data;
    return list.map((item) => Order.fromJson(item)).toList();
  }

  Future<Order> getOrderDetails(int id) async {
    final response = await Api().get(
      url: '${Links.baseUrl}/orders/$id',
      token: await _token(),
    );
    print('ORDER DETAILS: $response');
    return Order.fromJson(response['order'] ?? response['data'] ?? response);
  }

  /// يرجع رقم الطلب الجديد، أو null إذا لم يوجد في الرد
  Future<int?> createOrder(Map<int, DateTime> items) async {
    final response = await Api().postJson(
      url: '${Links.baseUrl}/orders',
      token: await _token(),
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
    if (response is! Map) return null;
    final data = response['data'] ?? response['order'] ?? response;
    return data is Map ? int.tryParse('${data['id']}') : null;
  }

  Future<void> payOrder(int orderId, String imagePath) async {
    await Api().postImage(
      url: '${Links.baseUrl}/orders/$orderId/payment',
      field: 'image',
      filePath: imagePath,
      token: await _token(),
    );
  }
}
