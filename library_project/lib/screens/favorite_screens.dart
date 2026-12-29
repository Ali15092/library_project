import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:library_project/components/book_component.dart';
import 'package:library_project/components/common.dart';
import 'package:library_project/provider/favorite_provider.dart';
import 'package:library_project/screens/book_details_screen.dart';

class FavoriteScreens extends StatefulWidget {
  const FavoriteScreens({super.key});

  @override
  State<FavoriteScreens> createState() => _FavoriteScreensState();
}

class _FavoriteScreensState extends State<FavoriteScreens> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<FavoriteProvider>().getFavorites();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<FavoriteProvider>();
    final books = provider.favoriteBook;
    return StatusView(
      status: provider.getAllBooksStatus,
      error: provider.errorMessage,
      isEmpty: books.isEmpty,
      onRetry: provider.getFavorites,
      child: ListView.builder(
        itemCount: books.length,
        itemBuilder: (_, i) => Card(
          child: ListTile(
            leading: BookImage(books[i].image, width: 50),
            title: Text(books[i].name),
            subtitle: Text(books[i].author),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => BookDetailsScreen(book: books[i]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
