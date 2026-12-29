import 'package:library_project/constants/data.dart';
import 'package:library_project/models/order.dart';
import 'package:library_project/services/orders_service.dart';
import 'package:material_ui/material_ui.dart';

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

  /// ينشئ الطلب ثم يرفع صورة الفاتورة
  Future<({bool created, String? error})> checkout(
      Map<int, DateTime> items, String imagePath) async {
    final int? id;
    try {
      id = await OrdersService().createOrder(items);
    } catch (e) {
      return (created: false, error: e.toString());
    }
    String? error;
    try {
      if (id == null) {
        error = 'Order id missing in response';
      } else {
        await OrdersService().payOrder(id, imagePath);
      }
    } catch (e) {
      error = e.toString();
    }
    await getAllOrders();
    return (created: true, error: error);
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
