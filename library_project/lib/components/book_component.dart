import 'package:library_project/constants/myWidgets.dart';
import 'package:library_project/constants/styles.dart';
import 'package:library_project/models/book.dart';
import 'package:library_project/screens/book_details_screen.dart';
import 'package:material_ui/material_ui.dart';

class BookComponent extends StatelessWidget {
  const new({super.key, required this.book});
  final Book book;
  @override
  Widget build(BuildContext context) {
    return Card(
      //shape: Border.all(color: Colors.blueGrey, width: 2),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
        side: BorderSide(color: Colors.blueGrey, width: 2),
      ),
      elevation: 6,
      shadowColor: Colors.black,
      borderOnForeground: false,

      // color: const Color.fromARGB(255, 58, 57, 57),
      color: Styles.cardColor,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: InkWell(
          onTap: () => {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => BookDetailsScreen(book: book),
              ),
            ),
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(1.0),
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Styles.borderColor),
                  ),
                  child: Image(width: 125, image: AssetImage(book.image)),
                ),
              ),
              Text(book.name, style: myTextStyle()),
              Text(book.author, style: myTextStyle()),
              Text(book.description, style: myTextStyle()),
            ],
          ),
        ),
      ),
    );
  }
}
