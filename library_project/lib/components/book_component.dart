import 'package:library_project/models/book.dart';
import 'package:library_project/screens/book_details_screen.dart';
import 'package:material_ui/material_ui.dart';

class BookImage extends StatelessWidget {
  const BookImage(this.url, {super.key, this.width});
  final String url;
  final double? width;

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      width: width,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => Icon(Icons.book, size: width ?? 60),
    );
  }
}

class BookComponent extends StatelessWidget {
  const BookComponent({super.key, required this.book});
  final Book book;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => BookDetailsScreen(book: book)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(child: BookImage(book.image)),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                children: [
                  Text(book.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text(book.author,
                      maxLines: 1, overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
