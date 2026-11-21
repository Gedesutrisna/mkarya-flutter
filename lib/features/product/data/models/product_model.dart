class ProductModel {
  final dynamic id;
  final dynamic freelancerId;
  final String freelancerName;
  final String name;
  final String category;
  final String description;
  final double price;
  final int estimatedDays;
  final List<String> photos;
  final double rating;
  final DateTime createdAt;

  const ProductModel({
    required this.id,
    this.freelancerId = 1,
    required this.freelancerName,
    String? name,
    String? title,
    required this.category,
    required this.description,
    required this.price,
    int? estimatedDays,
    int? deliveryTimeDays,
    this.photos = const [],
    this.rating = 5.0,
    required this.createdAt,
  }) : name = name ?? title ?? '',
       estimatedDays = estimatedDays ?? deliveryTimeDays ?? 1;

  String get title => name;
  int get deliveryTimeDays => estimatedDays;

  ProductModel copyWith({
    dynamic id,
    dynamic freelancerId,
    String? freelancerName,
    String? name,
    String? category,
    String? description,
    double? price,
    int? estimatedDays,
    List<String>? photos,
    double? rating,
    DateTime? createdAt,
  }) {
    return ProductModel(
      id: id ?? this.id,
      freelancerId: freelancerId ?? this.freelancerId,
      freelancerName: freelancerName ?? this.freelancerName,
      name: name ?? this.name,
      category: category ?? this.category,
      description: description ?? this.description,
      price: price ?? this.price,
      estimatedDays: estimatedDays ?? this.estimatedDays,
      photos: photos ?? this.photos,
      rating: rating ?? this.rating,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
