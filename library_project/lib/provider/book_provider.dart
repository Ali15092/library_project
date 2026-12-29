import 'package:library_project/models/book.dart';
import 'package:library_project/services/book_list_service.dart';
import 'package:material_ui/material_ui.dart';
import 'package:library_project/constants/data.dart';

class BookProvider extends ChangeNotifier {
  List<Book> allBooks = [];
  List<Book> specificBook = [];
  ServiceStatus allBookStatus = ServiceStatus.initial;
  ServiceStatus specificBookStatus = ServiceStatus.initial;
  String allBooksError = '';
  String specificBookError = '';

  Future<void> getAllBooks() async {
    allBookStatus = ServiceStatus.loading;
    notifyListeners();

    try {
      allBooks = await BookListService().getAllBooks();
      allBookStatus = ServiceStatus.loaded;
    } catch (e) {
      allBooksError = e.toString();
      allBookStatus = ServiceStatus.error;
    }
    notifyListeners();
  }


  Future<void> searchBooks(String query) async {
  specificBookStatus = ServiceStatus.loading;
  notifyListeners();

  try {
    specificBook = await BookListService().searchBooks(query);
    specificBookStatus = ServiceStatus.loaded;
  } catch (e) {
    specificBookError = e.toString();
    specificBookStatus = ServiceStatus.error;
  }
  notifyListeners();
}
}