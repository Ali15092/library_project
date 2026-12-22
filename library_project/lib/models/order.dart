import 'package:library_project/models/book.dart';

class Order {
  final String orderStatus;
  final String orderdAt;
  List<Book> order = [];
  new({required this.orderStatus, required this.orderdAt});
}
