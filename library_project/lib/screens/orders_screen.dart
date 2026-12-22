import 'package:library_project/constants/styles.dart';
import 'package:library_project/models/order.dart';
import 'package:library_project/services/testing.dart';
import 'package:material_ui/material_ui.dart';

class OrdersScreen extends StatelessWidget {
  OrdersScreen({super.key});

  final List<Order> orders = Testing().orders;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Styles.scaffoldColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              SizedBox(
                height: 50,
                child: SearchBar(
                  leading: const Icon(Icons.search),
                  hintText: 'search book',
                ),
              ),
              SizedBox(height: Styles.smallSize),
              Expanded(
                child: ListView.builder(
                  itemCount: orders.length,
                  itemBuilder: (context, int index) {
                    final Order order = orders[index];
                    return Padding(
                      padding: const EdgeInsets.all(2.0),
                      child: ListTile(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(8),
                        ),
                        tileColor: Styles.cardColor,
                        title: Text(
                          order.orderStatus,
                          style: TextStyle(
                            color: Styles.fontColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        subtitle: Text(
                          order.orderdAt,
                          style: TextStyle(
                            color: Styles.fontColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
