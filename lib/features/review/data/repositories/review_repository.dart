import '../models/review_model.dart';

abstract class IReviewRepository {
  Future<List<ReviewModel>> getReviewsByBookingId(String bookingId);
  Future<void> submitReview(ReviewModel review);
}

class ReviewRepository implements IReviewRepository {
  final List<ReviewModel> _reviews = [];

  @override
  Future<List<ReviewModel>> getReviewsByBookingId(String bookingId) async {
    // TODO: Mahasiswa dapat menghubungkan ke database/API ulasan
    return _reviews.where((r) => r.bookingId == bookingId).toList();
  }

  @override
  Future<void> submitReview(ReviewModel review) async {
    // Validasi aturan: maksimal 3 foto
    if (review.photoUrls.length > ReviewModel.maxPhotos) {
      throw ArgumentError(
        'Maksimal lampiran adalah ${ReviewModel.maxPhotos} foto.',
      );
    }
    _reviews.insert(0, review);
  }
}
