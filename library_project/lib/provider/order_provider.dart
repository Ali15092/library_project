import 'package:library_project/models/order.dart';
import 'package:library_project/services/orders_service.dart';
import 'package:material_ui/material_ui.dart';
import 'package:library_project/constants/data.dart';

class OrderProvider extends ChangeNotifier {
  List<Order> orders = [];
  Order? order;
  ServiceStatus getAllOrdersStatus = ServiceStatus.initial;
  ServiceStatus getOrderDetailsStatus = ServiceStatus.initial;
  String ordersError = '';
  String detailsError = '';

  Future<void> getAllOrders() async {
    getAllOrdersStatus = ServiceStatus.loading;
    notifyListeners();

    try {
      orders = await OrdersService().getOrders();
      getAllOrdersStatus = ServiceStatus.loaded;
    } catch (e) {
      ordersError = e.toString();
      getAllOrdersStatus = ServiceStatus.error;
    }
    notifyListeners();
  }

  Future<void> getOrderDetails(int id) async {
    order = null;
    getOrderDetailsStatus = ServiceStatus.loading;
    notifyListeners();

    try {
      order = await OrdersService().getOrderDetails(id);
      getOrderDetailsStatus = ServiceStatus.loaded;
    } catch (e) {
      detailsError = e.toString();
      getOrderDetailsStatus = ServiceStatus.error;
    }
    notifyListeners();
  }

  Future<String?> createOrder(Map<int, DateTime> items) async {
    try {
      await OrdersService().createOrder(items);
      await getAllOrders();
      return null;
    } catch (e) {
      return e.toString();
    }
  }

  Future<String?> payOrder(int orderId, String imagePath) async {
  try {
    await OrdersService().payOrder(orderId, imagePath);
    await getAllOrders();
    return null;
  } catch (e) {
    return e.toString();
  }
}
}