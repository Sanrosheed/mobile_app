class Item {
  final int id;
  final String title;
  final String description;
  final String category;
  final String createdAt;

  Item({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.createdAt,
  });

  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      category: json['category'],
      createdAt: json['created_at'] ?? '',
    );
  }
}
