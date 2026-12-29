import 'package:library_project/models/book.dart';
import 'package:library_project/models/order.dart';
import 'package:library_project/services/getAllBooks.dart';
import 'package:library_project/services/getFavoriteBook.dart';
import 'package:library_project/services/get_order.dart';
import 'package:material_ui/material_ui.dart';


enum status { initial, loading, loaded }
class Testing extends ChangeNotifier {
  status s = status.loading;
  List<Book> allBooks = [];
  List<Book> favoriteBooks = [];
  List<Order> orders = [];
  getBookList() async {
    allBooks = await GetAllBooks().getAllBooks();
    s = status.loaded;
    notifyListeners();
  }

  getFavoriteBook() async {
    favoriteBooks = await GetFavoriteBook().getFavoriteBook();
    notifyListeners();
  }

  getOrders() async {
    orders = await OrderService().getOrders();
    notifyListeners();
  }
}
