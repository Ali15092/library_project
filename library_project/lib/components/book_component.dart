import 'package:library_project/constants/myWidgets.dart';
import 'package:library_project/constants/styles.dart';
import 'package:library_project/models/book.dart';
import 'package:material_ui/material_ui.dart';

class BookComponent extends StatelessWidget {
  const new({super.key, required this.book});
  final Book book;
  @override
  Widget build(BuildContext context) {
    return Card(
      borderOnForeground: false,

      // color: const Color.fromARGB(255, 58, 57, 57),
      color: Color(Styles.cardColor),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(1.0),
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Color(Styles.borderColor)),
                ),
                child: Image(width: 125, image: AssetImage(book.image)),
              ),
            ),
            Text(book.title, style: myTextStyle()),
            Text(book.author, style: myTextStyle()),
            Text(book.descreption, style: myTextStyle()),
          ],
        ),
      ),
    );
  }
}
