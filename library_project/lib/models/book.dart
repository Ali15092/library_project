class Book {
  final String name;
  final String author;
  final String description;
  final int copies;
  final double price;
  final String category;
  final String image;

  const new({
    required this.name,
    required this.author,
    required this.copies,
    required this.image,
    required this.category,
    required this.price,
    required this.description,
  });
  factory Book.fromJson(jsonData) {
    return Book(
      name: jsonData['name'],
      author: jsonData['author'],
      copies: jsonData['copoies'],
      image: jsonData['image'],
      category: jsonData['category'],
      price: jsonData['price'],
      description: jsonData['description'],
    );
  }

  String isAvailable() {
    if (this.copies > 0)
      return ("yes");
    else
      return ("No");
  }
}
