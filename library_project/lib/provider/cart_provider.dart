import 'package:library_project/models/book.dart';
import 'package:material_ui/material_ui.dart';

// سلة الطلب: محفوظة في التطبيق فقط حتى يتم إرسالها
class CartProvider extends ChangeNotifier {
  final Map<int, Book> books = {};
  DateTime? returnDate;

  // الشكل الذي يتوقعه الطلب: تاريخ الإرجاع نفسه لكل كتاب
  Map<int, DateTime> get items =>
      {for (final id in books.keys) id: returnDate!};

  void add(Book book) {
    books[book.id] = book;
    notifyListeners();
  }

  void setDate(DateTime date) {
    returnDate = date;
    notifyListeners();
  }

  void remove(int id) {
    books.remove(id);
    notifyListeners();
  }

  void clear() {
    books.clear();
    returnDate = null;
    notifyListeners();
  }

}
