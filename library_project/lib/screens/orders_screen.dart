import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:library_project/components/common.dart';
import 'package:library_project/l10n/app_strings.dart';
import 'package:library_project/provider/order_provider.dart';
import 'package:library_project/screens/order_details_screen.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<OrderProvider>().getAllOrders();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<OrderProvider>();
    final orders = provider.orders;
    return StatusView(
      status: provider.getAllOrdersStatus,
      error: provider.ordersError,
      isEmpty: orders.isEmpty,
      onRetry: provider.getAllOrders,
      child: RefreshIndicator(
        onRefresh: provider.getAllOrders,
        child: ListView.builder(
          itemCount: orders.length,
          itemBuilder: (_, i) {
            final order = orders[i];
            final key = 'status_${order.orderStatus}';
            final status = context.tr(key);
            return Card(
              child: ListTile(
                title: Text('${context.tr('order')} #${order.id}'),
                subtitle: Text(
                  '${context.tr('date of order')}: ${order.returnDate}',
                ),
                trailing: Text(status == key ? order.orderStatus : status),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => OrderDetails(orderId: order.id),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
