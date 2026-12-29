import 'package:library_project/models/book.dart';

class Order {
  final int id;
  final String user;
  final bool isPaid;
  final double totalPrice;
  final String orderStatus;
  final String orderedAt;
  final List<Book> books;

  const Order({
    required this.id,
    this.user = '',
    this.isPaid = false,
    this.totalPrice = 0,
    required this.orderStatus,
    this.orderedAt = '',
    this.books = const [],
  });

  // تاريخ الإرجاع واحد لكل كتب الطلب
  String get returnDate =>
      books.isEmpty ? '-' : books.first.returnDate ?? '-';

  factory Order.fromJson(jsonData) {
    return Order(
      id: jsonData['id'],
      user: jsonData['user'] ?? '',
      isPaid: jsonData['is_paid'] == true || jsonData['is_paid'] == 1,
      totalPrice: double.tryParse('${jsonData['totalPrice']}') ?? 0,
      orderStatus: jsonData['order_status'],
      orderedAt: jsonData['ordered_at'] ?? '',
      books: ((jsonData['books'] ?? []) as List)
          .map((item) => Book.fromJson(item))
          .toList(),
    );
  }
}