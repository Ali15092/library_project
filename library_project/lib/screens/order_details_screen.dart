import 'package:flutter/widgets.dart';
import 'package:library_project/constants/myWidgets.dart';
import 'package:library_project/constants/styles.dart';
import 'package:library_project/models/book.dart';
import 'package:library_project/models/order.dart';
import 'package:library_project/services/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class OrderDetails extends StatelessWidget {
  const new({super.key, required this.order});
  final Order order;

  @override
  Widget build(BuildContext context) {
    List<Book> books = order.order;
    int numberOfbook = books.length;
    double price = 0;
    for (int i = 0; i < numberOfbook; i++) {
      price += books[i].price;
    }
    return Consumer<Testing>(
      builder: (BuildContext context, testing, Widget? child) {
        return Scaffold(
          backgroundColor: Styles.scaffoldColor,
          body: SafeArea(
            child: Padding(
              padding: MyWidgets.edges(),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 50,
                    child: SearchBar(
                      leading: const Icon(Icons.search),
                      hintText: 'search book',
                    ),
                  ),
                  SizedBox(height: 20),
                  Container(
                    alignment: Alignment.topLeft,
                    child: Text(
                      "number of books : $numberOfbook\ntotal price : \n date of send",
                    ),
                  ),
                  SizedBox(height: Styles.smallSize),
                  Expanded(
                    child: ListView.builder(
                      itemCount: books.length,
                      itemBuilder: (context, int index) {
                        return Padding(
                          padding: const EdgeInsets.all(2.0),
                          child: ListTile(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(8),
                            ),
                            tileColor: Styles.cardColor,
                            leading: Image.asset(books[index].image),
                            title: Text(
                              books[index].name,
                              style: TextStyle(
                                color: Styles.fontColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Text(
                              books[index].author,
                              style: TextStyle(
                                color: Styles.fontColor,
                                fontWeight: FontWeight.bold,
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
      },
    );
  }
}
