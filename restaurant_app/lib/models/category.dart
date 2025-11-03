class Category {
  final String id;
  final String name;
  final String? description;
  final String? icon;
  final int order;

  Category({
    required this.id,
    required this.name,
    this.description,
    this.icon,
    required this.order,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      icon: json['icon'] as String?,
      order: json['order'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'icon': icon,
      'order': order,
    };
  }
}
