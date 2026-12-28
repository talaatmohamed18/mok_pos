class Product {
  const Product({
    required this.title,
    required this.subtitle,
    required this.price,
    required this.imageUrl,
  });

  final String title;
  final String? subtitle;
  final String price;
  final String imageUrl;
}
