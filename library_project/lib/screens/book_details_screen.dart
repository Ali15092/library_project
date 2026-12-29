import 'package:library_project/components/my_elevated_button.dart';
import 'package:library_project/constants/styles.dart';
import 'package:library_project/models/book.dart';
import 'package:library_project/services/Testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class BookDetailsScreen extends StatelessWidget {
  const new({super.key, required this.book});
  final Book book;
  @override
  Widget build(BuildContext context) {
    return Consumer<Testing>(
      builder: (BuildContext context, testing, Widget? child) {
        return Scaffold(
          backgroundColor: Styles.scaffoldColor,
          body: Center(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 50),
                    child: Center(child: Image.asset(book.image, width: 170)),
                  ),
                  SizedBox(height: 10),
                  Container(
                    transformAlignment: Alignment.topLeft,
                    child: Text(
                      "Inforamation",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Container(
                    alignment: Alignment.topLeft,
                    padding: EdgeInsets.only(left: 16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: Colors.white,
                      border: BoxBorder.all(color: Colors.blueGrey),
                    ),
                    child: Text(
                      "Title : ${book.name}\nAuthor : ${book.author}\nDescreption : ${book.description}\nPrice : ${book.price}\$\nAvailable :${book.isAvailable()}\nCategory : ${book.category}",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  SizedBox(height: 10),

                  MyElevatedButton(
                    text: "add to favorite",
                    color: Colors.redAccent,
                    ontap: () {
                      //testing.addBookToFavorite(book);
                    },
                  ),
                  SizedBox(height: 10),
                  MyElevatedButton(
                    text: "add to orders",
                    color: Colors.green[500],
                    ontap: () {
                      //testing.addBookToOrder(book);
                    },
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
