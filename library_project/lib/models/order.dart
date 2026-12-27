import 'package:library_project/models/book.dart';

class Order {
  final int id;
  final String user;
  final bool isPaid;
  final double totalPrice;
  final String orderStatus;
  final String orderedAt;
  final List<Book> books;

  new({
    required this.id,
    this.user = '',
    this.isPaid = false,
    this.totalPrice = 0,
    required this.orderStatus,
    required this.orderedAt,
    this.books = const [], required String orderdAt,
  });

  factory Order.fromJson(jsonData) {
    return Order(
      id: jsonData['id'],
      user: jsonData['user'] ?? '',
      isPaid: jsonData['is_paid'] == true || jsonData['is_paid'] == 1,
      totalPrice: double.tryParse('${jsonData['totalPrice']}') ?? 0,
      orderStatus: jsonData['order_status'],
      orderedAt: jsonData['ordered_at'],
      books: ((jsonData['books'] ?? []) as List)
          .map((item) => Book.fromJson(item))
          .toList(), orderdAt: '',
    );
  }
}