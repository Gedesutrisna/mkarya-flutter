enum BookingStatus {
  pending,
  inProgress,
  completed,
  cancelled;

  String get label {
    switch (this) {
      case BookingStatus.pending:
        return 'Menunggu';
      case BookingStatus.inProgress:
        return 'Diproses';
      case BookingStatus.completed:
        return 'Selesai';
      case BookingStatus.cancelled:
        return 'Dibatalkan';
    }
  }

  static BookingStatus fromString(String val) {
    return BookingStatus.values.firstWhere(
      (e) => e.name.toLowerCase() == val.toLowerCase(),
      orElse: () => BookingStatus.pending,
    );
  }
}

class BookingModel {
  final String id;
  final String productId;
  final String productTitle;
  final String freelancerName;
  final String clientName;
  final String clientContact;
  final String clientNotes;
  final double price;
  final DateTime bookingDate;
  final DateTime targetCompletionDate;
  final BookingStatus status;

  const BookingModel({
    required this.id,
    required this.productId,
    required this.productTitle,
    required this.freelancerName,
    required this.clientName,
    required this.clientContact,
    required this.clientNotes,
    required this.price,
    required this.bookingDate,
    required this.targetCompletionDate,
    this.status = BookingStatus.pending,
  });

  BookingModel copyWith({
    String? id,
    String? productId,
    String? productTitle,
    String? freelancerName,
    String? clientName,
    String? clientContact,
    String? clientNotes,
    double? price,
    DateTime? bookingDate,
    DateTime? targetCompletionDate,
    BookingStatus? status,
  }) {
    return BookingModel(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      productTitle: productTitle ?? this.productTitle,
      freelancerName: freelancerName ?? this.freelancerName,
      clientName: clientName ?? this.clientName,
      clientContact: clientContact ?? this.clientContact,
      clientNotes: clientNotes ?? this.clientNotes,
      price: price ?? this.price,
      bookingDate: bookingDate ?? this.bookingDate,
      targetCompletionDate: targetCompletionDate ?? this.targetCompletionDate,
      status: status ?? this.status,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'productId': productId,
      'productTitle': productTitle,
      'freelancerName': freelancerName,
      'clientName': clientName,
      'clientContact': clientContact,
      'clientNotes': clientNotes,
      'price': price,
      'bookingDate': bookingDate.toIso8601String(),
      'targetCompletionDate': targetCompletionDate.toIso8601String(),
      'status': status.name,
    };
  }

  factory BookingModel.fromMap(Map<String, dynamic> map) {
    return BookingModel(
      id: map['id'] as String,
      productId: map['productId'] as String,
      productTitle: map['productTitle'] as String,
      freelancerName: map['freelancerName'] as String,
      clientName: map['clientName'] as String,
      clientContact: map['clientContact'] as String,
      clientNotes: map['clientNotes'] as String,
      price: (map['price'] as num).toDouble(),
      bookingDate: DateTime.parse(map['bookingDate'] as String),
      targetCompletionDate: DateTime.parse(map['targetCompletionDate'] as String),
      status: BookingStatus.fromString(map['status'] as String),
    );
  }
}

