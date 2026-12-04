import 'package:flutter/widgets.dart';
import 'package:library_project/models/book.dart';
import 'package:material_ui/material_ui.dart';

class BookComponent extends StatelessWidget {
  const new({super.key, required this.book});
  final Book book;
  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color.fromARGB(255, 58, 57, 57),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.amber),
                ),
                child: Image(width: 125, image: AssetImage(book.image)),
              ),
            ),
            Text(
              book.title,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight(500),
                fontSize: 16,
              ),
            ),
            Text(
              book.author,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight(500),
              ),
            ),
            Text(
              book.descreption,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight(500),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
