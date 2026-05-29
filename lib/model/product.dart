class Product {
  final String imageUrl;
  final String title;
  final double price;
  final double rating;


  Product({
    required this.imageUrl,
    required this.title,
    required this.price,
    required this.rating,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      imageUrl: json['image'] ?? '',
      title: json['title'] ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      rating: (json['rating']?['rate'] as num?)?.toDouble() ?? 0.0,
    );
  }
}