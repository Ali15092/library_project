import 'package:library_project/components/my_choice_chip.dart';
import 'package:library_project/components/my_grid_view.dart';
import 'package:library_project/constants/myWidgets.dart';
import 'package:library_project/constants/styles.dart';
import 'package:library_project/models/book.dart';
import 'package:material_ui/material_ui.dart';

class Books_list_widget extends StatelessWidget {
  const new({
    super.key,
    required this.books,
  });

  final List<Book> books;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: MyWidgets.edges(),
        child: Column(
          children: [
            SizedBox(
              height: 50,
              child: SearchBar(
                leading: Icon(Icons.search),
                hintText: "search book",
              ),
            ),
            SizedBox(height: Styles.smallSize),
            SizedBox(
              height: 50,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  MyChoiceChip(text: "All", selected: true),
                  MyChoiceChip(text: "Kids"),
                  MyChoiceChip(text: "Science"),
                  MyChoiceChip(text: "History"),
                  MyChoiceChip(text: "Novel"),
                ],
              ),
            ),
            MyGridViewBuilder(books: books),
          ],
        ),
      ),
    );
  }
}
