import 'package:library_project/constants/myWidgets.dart';
import 'package:library_project/constants/styles.dart';
import 'package:library_project/models/order.dart';
import 'package:library_project/screens/order_details_screen.dart';
import 'package:library_project/services/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class OrdersScreen extends StatelessWidget {
  OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<Testing>(
      builder: (BuildContext context, testing, Widget? child) {
        return Scaffold(
          backgroundColor: Styles.scaffoldColor,
          body: SafeArea(
            child: Padding(
              padding: MyWidgets.edges(),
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
                      physics: ScrollPhysics.bouncing(),

                      itemCount: testing.orders.length,
                      itemBuilder: (context, int index) {
                        final Order order = testing.orders[index];
                        return Padding(
                          padding: const EdgeInsets.all(2.0),
                          child: ListTile(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) {
                                    return OrderDetails(order: order);
                                  },
                                ),
                              );
                            },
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
                            trailing: Text(order.orderStatus),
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
      },
    );
  }
}
