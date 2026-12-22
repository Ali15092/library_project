import 'package:library_project/constants/styles.dart';
import 'package:library_project/models/book.dart';
import 'package:library_project/services/testing.dart';
import 'package:material_ui/material_ui.dart';

class FavoriteScreens extends StatelessWidget {
  FavoriteScreens({super.key});

  final List<Book> books = Testing().favoriteBooks;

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
                  itemCount: books.length,
                  itemBuilder: (context, int index) {
                    final Book book = books[index];
                    return Padding(
                      padding: const EdgeInsets.all(2.0),
                      child: ListTile(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(8),
                        ),
                        tileColor: Styles.cardColor,
                        leading: Image.asset(book.image),
                        title: Text(
                          book.name,
                          style: TextStyle(
                            color: Styles.fontColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        subtitle: Text(
                          book.author,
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
  }
}
