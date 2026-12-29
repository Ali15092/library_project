import 'package:library_project/constants/myWidgets.dart';
import 'package:library_project/constants/styles.dart';
import 'package:library_project/models/book.dart';
import 'package:library_project/services/Testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class FavoriteScreens extends StatefulWidget {
  FavoriteScreens({super.key});

  @override
  State<FavoriteScreens> createState() => _FavoriteScreensState();
}

class _FavoriteScreensState extends State<FavoriteScreens> {
  @override
  void initState() {
    super.initState();
    context.read<Testing>().getFavoriteBook();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<Testing>(
      builder: (BuildContext context, testing, Widget? child) {
        return Scaffold(
          backgroundColor: Styles.scaffoldColor,
          body: SafeArea(
            child: Padding(
              padding: MyWidgets.edges(),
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
                      physics: ScrollPhysics.bouncing(),

                      itemCount: testing.favoriteBooks.length,
                      itemBuilder: (context, int index) {
                        final Book book = testing.favoriteBooks[index];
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
      },
    );
  }
}
