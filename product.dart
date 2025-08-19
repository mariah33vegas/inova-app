class Product {
  final int id;
  final String name;
  final String price;
  final String? salePrice;
  final String? regularPrice;
  final String? shortDescription;
  final List<String> images;

  Product({
    required this.id,
    required this.name,
    required this.price,
    this.salePrice,
    this.regularPrice,
    this.shortDescription,
    required this.images,
  });

  factory Product.fromJson(Map<String, dynamic> j) {
    return Product(
      id: j['id'],
      name: j['name'] ?? '',
      price: j['price']?.toString() ?? '',
      salePrice: j['sale_price']?.toString(),
      regularPrice: j['regular_price']?.toString(),
      shortDescription: (j['short_description'] ?? '').toString(),
      images: (j['images'] as List? ?? []).map((e) => e['src'] as String).toList(),
    );
  }
}
