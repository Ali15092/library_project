import 'package:library_project/models/book.dart';

class Order {
  final String orderStatus;
  final String orderdAt;
  final Book book;

  new({required this.orderStatus, required this.orderdAt, required this.book});
}
