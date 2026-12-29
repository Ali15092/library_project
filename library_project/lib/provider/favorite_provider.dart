import 'package:library_project/models/book.dart';
import 'package:library_project/services/favorite_service.dart';
import 'package:material_ui/material_ui.dart';
import 'package:library_project/constants/data.dart';

class FavoriteProvider extends ChangeNotifier {
  List<Book> favoriteBook = [];
  String errorMessage = '';
  ServiceStatus getAllBooksStatus = ServiceStatus.initial;

  Future<String?> addBookToFavorite(int bookId) async {
    try {
      await FavoriteService().addBookToFavorite(bookId: bookId);
      await getFavorites();
      return null;
    } catch (e) {
      return e.toString();
    }
  }

  Future<void> getFavorites() async {
    getAllBooksStatus = ServiceStatus.loading;
    notifyListeners();

    try {
      favoriteBook = await FavoriteService().getFavoriteBook();
      getAllBooksStatus = ServiceStatus.loaded;
    } catch (e) {
      errorMessage = e.toString();
      getAllBooksStatus = ServiceStatus.error;
    }
    notifyListeners();
  }
}
