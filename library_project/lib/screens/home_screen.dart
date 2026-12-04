import 'package:library_project/components/Book_component.dart';
import 'package:library_project/models/book.dart';
import 'package:library_project/services/testing.dart';
import 'package:material_ui/material_ui.dart';

class homeScreen extends StatelessWidget {
  new({super.key});
  @override
  List<Book> books = Testing().bookList;
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 121, 125, 131),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(
            top: 45,
            right: 20,
            left: 20,
            bottom: 16,
          ),
          child: Column(
            children: [
              SearchBar(leading: Icon(Icons.search), hintText: "search a book"),
              SizedBox(
                height: 60,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(1.0),
                      child: ChoiceChip(
                        selectedColor: Color.fromARGB(255, 114, 159, 230),
                        labelStyle: TextStyle(
                          fontWeight: FontWeight(1000),
                          fontSize: 16,
                        ),
                        label: Text("All"),
                        selected: true,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(1.0),
                      child: ChoiceChip(
                        selectedColor: Color.fromARGB(255, 114, 159, 230),
                        labelStyle: TextStyle(fontWeight: FontWeight(1000)),
                        label: Text("Science"),
                        selected: false,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(1.0),
                      child: ChoiceChip(
                        selectedColor: Color.fromARGB(255, 114, 159, 230),
                        labelStyle: TextStyle(fontWeight: FontWeight(1000)),
                        label: Text("Kids"),
                        selected: false,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(1.0),
                      child: ChoiceChip(
                        selectedColor: Color.fromARGB(255, 114, 159, 230),
                        labelStyle: TextStyle(fontWeight: FontWeight(1000)),
                        label: Text("History"),
                        selected: false,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(1.0),
                      child: ChoiceChip(
                        selectedColor: Color.fromARGB(255, 114, 159, 230),
                        labelStyle: TextStyle(fontWeight: FontWeight(1000)),
                        label: Text("Romans"),
                        selected: false,
                      ),
                    ),
                  ],
                ),
              ),
              GridView.builder(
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
              ),
            ],
          ),
        ),
      ),
    );
  }
}
