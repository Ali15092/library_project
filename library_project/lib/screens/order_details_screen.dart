import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:library_project/constants/myWidgets.dart';
import 'package:library_project/constants/styles.dart';
import 'package:library_project/models/book.dart';
import 'package:library_project/models/order.dart';
import 'package:library_project/services/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class OrderDetails extends StatefulWidget {
  const new({super.key, required this.order});
  final Order order;

  @override
  State<OrderDetails> createState() => _OrderDetailsState();
}

class _OrderDetailsState extends State<OrderDetails> {
  File? _image;
  final _picker = ImagePicker();
  @override
  Widget build(BuildContext context) {
    List<Book> books = widget.order.order;
    int numberOfbook = books.length;
    double price = 0;
    for (int i = 0; i < numberOfbook; i++) {
      price += books[i].price;
    }

    pickImage() async {
      final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        _image = File(pickedFile.path);
        setState(() {});
      }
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 50,
                    child: SearchBar(
                      leading: const Icon(Icons.search),
                      hintText: 'search book',
                    ),
                  ),
                  SizedBox(height: 20),
                  Text("Number of book :$numberOfbook"),
                  Text("total price : "),
                  Text("date of send "),
                  Row(
                    children: [
                      TextButton(
                        onPressed: () {
                          pickImage();
                        },
                        child: Text("select photo for bill "),
                      ),
                      SizedBox(width: 40),
                      _image == null
                          ? Text("no image picket")
                          : SizedBox(height: 45, child: Image.file(_image!)),
                    ],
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
