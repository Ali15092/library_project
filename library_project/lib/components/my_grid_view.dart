
import 'package:library_project/components/book_component.dart';
import 'package:library_project/models/book.dart';
import 'package:material_ui/material_ui.dart';

class MyGridViewBuilder extends StatelessWidget {
  const new({
    super.key,
    required this.books,
  });

  final List<Book> books;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.60,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: books.length,
      itemBuilder: (BuildContext context, int index) {
        return BookComponent(book: books[index]);
      },
    );
  }
}
