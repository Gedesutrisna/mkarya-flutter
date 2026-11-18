class ProductModel {
  final String id;
  final String title;
  final String category;
  final String description;
  final double price;
  final int deliveryTimeDays;
  final String freelancerName;
  final double rating;
  final DateTime createdAt;

  const ProductModel({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
    required this.price,
    required this.deliveryTimeDays,
    required this.freelancerName,
    this.rating = 5.0,
    required this.createdAt,
  });

  ProductModel copyWith({
    String? id,
    String? title,
    String? category,
    String? description,
    double? price,
    int? deliveryTimeDays,
    String? freelancerName,
    double? rating,
    DateTime? createdAt,
  }) {
    return ProductModel(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      description: description ?? this.description,
      price: price ?? this.price,
      deliveryTimeDays: deliveryTimeDays ?? this.deliveryTimeDays,
      freelancerName: freelancerName ?? this.freelancerName,
      rating: rating ?? this.rating,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'category': category,
      'description': description,
      'price': price,
      'deliveryTimeDays': deliveryTimeDays,
      'freelancerName': freelancerName,
      'rating': rating,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory ProductModel.fromMap(Map<String, dynamic> map) {
    return ProductModel(
      id: map['id'] as String,
      title: map['title'] as String,
      category: map['category'] as String,
      description: map['description'] as String,
      price: (map['price'] as num).toDouble(),
      deliveryTimeDays: (map['deliveryTimeDays'] as num).toInt(),
      freelancerName: map['freelancerName'] as String,
      rating: (map['rating'] as num?)?.toDouble() ?? 5.0,
      createdAt: DateTime.parse(map['createdAt'] as String),
    );
  }
}
