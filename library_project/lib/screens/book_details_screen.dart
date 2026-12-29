import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:library_project/components/book_component.dart';
import 'package:library_project/components/common.dart';
import 'package:library_project/constants/data.dart';
import 'package:library_project/l10n/app_strings.dart';
import 'package:library_project/models/book.dart';
import 'package:library_project/provider/cart_provider.dart';
import 'package:library_project/provider/favorite_provider.dart';

class BookDetailsScreen extends StatelessWidget {
  const BookDetailsScreen({super.key, required this.book});
  final Book book;

  @override
  Widget build(BuildContext context) {
    final available = book.copies > 0;
    final favorites = context.watch<FavoriteProvider>();
    final isFavorite = favorites.favoriteBook.any((b) => b.id == book.id);
    // لا نسمح بالإضافة قبل أن تصل قائمة المفضلة
    final ready = favorites.getAllBooksStatus == ServiceStatus.loaded;
    return Scaffold(
      appBar: AppBar(title: Text(book.name)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(child: BookImage(book.image, width: 170)),
          const SizedBox(height: 16),
          Text('${context.tr('author')}: ${book.author}'),
          if (book.category.isNotEmpty)
            Text('${context.tr('category')}: ${book.category}'),
          Text('${context.tr('price')}: ${book.price}\$'),
          Text(context.tr(available ? 'available' : 'unavailable')),
          const SizedBox(height: 8),
          Text(book.description),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
            label: Text(context.tr(isFavorite ? 'in_fav' : 'add_fav')),
            onPressed: isFavorite || !ready ? null : () async {
              final added = context.tr('added');
              final error = await context
                  .read<FavoriteProvider>()
                  .addBookToFavorite(book.id);
              if (context.mounted) showMessage(context, error ?? added);
            },
          ),
          FilledButton.icon(
            icon: const Icon(Icons.add_shopping_cart),
            label: Text(context.tr('add_cart')),
            onPressed: available
                ? () {
                    context.read<CartProvider>().add(book);
                    showMessage(context, context.tr('added'));
                  }
                : null,
          ),
        ],
      ),
    );
  }
}
