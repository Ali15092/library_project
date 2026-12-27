import 'package:library_project/models/book.dart';
import 'package:library_project/models/order.dart';
import 'package:library_project/services/getAllBooks.dart';
import 'package:library_project/services/getFavoriteBook.dart';
import 'package:library_project/services/get_order.dart';
import 'package:material_ui/material_ui.dart';

class Testing extends ChangeNotifier {
  List<Book> allBooks = [];
  List<Book> favoriteBooks = [];
  List<Order> orders = [];
  Future<List<Book>> getBookList() async {
    allBooks = await GetAllBooks().getAllBooks();
    return allBooks;
  }

  Future<List<Book>> getFavoriteBook() async {
    favoriteBooks = await GetFavoriteBook().getFavoriteBook();
    return favoriteBooks;
  }

  Future<List<Order>> getOrders() async {
    orders = await OrderService().getOrders();
    return orders;
  }

}
