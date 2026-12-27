class Book {
  final int id;
  final String name;
  final String author;
  final String description;
  final int copies;
  final double price;
  final String category;
  final String image;
  final String? returnDate;

  const new({
    required this.id,
    required this.name,
    required this.author,
    required this.copies,
    required this.price,
    this.description = '',
    this.category = '',
    this.image = '',
    this.returnDate,
  });

  factory Book.fromJson(jsonData) {
    return Book(
      id: jsonData['id'] ?? jsonData['book_id'],
      name: jsonData['name'],
      author: jsonData['author'],
      copies: jsonData['copies'],
      price: (jsonData['price'] as num).toDouble(),
      description: jsonData['description'] ?? '',
      category: jsonData['category'] ?? '',
      image: jsonData['image_path'] ?? '',
      returnDate: jsonData['return_date'],
    );
  }

  String isAvailable() => copies > 0 ? 'yes' : 'No';
}