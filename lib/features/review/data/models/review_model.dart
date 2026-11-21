class ReviewModel {
  final dynamic id; // Sesuai 'id' BIGSERIAL di tabel reviews
  final dynamic bookingId; // Sesuai 'booking_id' BIGINT
  final int rating; // Sesuai 'rating' SMALLINT (1-5 bintang)
  final String comment; // Sesuai 'comment' TEXT
  final List<String> photoUrls; // Sesuai relasi tabel 'review_photos'
  final DateTime createdAt; // Sesuai 'created_at' TIMESTAMPTZ

  const ReviewModel({
    required this.id,
    required this.bookingId,
    required this.rating,
    required this.comment,
    this.photoUrls = const [],
    required this.createdAt,
  });

  static const int maxPhotos = 3; // Batas validasi foto

  /// Konversi ke format Map snake_case untuk tabel 'reviews' di Supabase
  Map<String, dynamic> toSupabaseMap() {
    return {'booking_id': bookingId, 'rating': rating, 'comment': comment};
  }

  /// Parsing data dari respon tabel 'reviews' di Supabase
  factory ReviewModel.fromSupabase(
    Map<String, dynamic> map, {
    List<String>? photos,
  }) {
    return ReviewModel(
      id: map['id'],
      bookingId: map['booking_id'],
      rating: (map['rating'] as num?)?.toInt() ?? 5,
      comment: map['comment'] ?? '',
      photoUrls: photos ?? const [],
      createdAt: map['created_at'] != null
          ? DateTime.parse(map['created_at'])
          : DateTime.now(),
    );
  }
}
