class Category {
  final int id;
  final String name;
  final String? image;

  Category({required this.id, required this.name, this.image});

  factory Category.fromJson(Map<String, dynamic> j) {
    return Category(
      id: j['id'],
      name: j['name'] ?? '',
      image: (j['image'] != null) ? j['image']['src'] : null,
    );
  }
}
