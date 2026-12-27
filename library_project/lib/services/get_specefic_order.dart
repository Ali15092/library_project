import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:library_project/constants/links.dart';
import 'package:library_project/helper/Api.dart';
import 'package:library_project/models/order.dart';

Future<Order> getOrderDetails(int id) async {
  final token = await const FlutterSecureStorage().read(key: 'token');

  final response = await Api().get(
    url: '${Links.baseUrl}/orders/$id',
    token: token,
  );

  return Order.fromJson(response['data'] ?? response);
}