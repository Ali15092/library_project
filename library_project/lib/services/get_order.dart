import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:library_project/constants/links.dart';
import 'package:library_project/helper/Api.dart';
import 'package:library_project/models/order.dart';

class OrderService {
  Future<List<Order>> getOrders() async {
    final token = await const FlutterSecureStorage().read(key: 'token');

    final List<dynamic> data = await Api().get(
      url: '${Links.baseUrl}/orders',
      token: token,
    );

    return data.map((item) => Order.fromJson(item)).toList();
  }
}