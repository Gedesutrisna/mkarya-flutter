import 'package:flutter/foundation.dart';
import '../../data/models/review_model.dart';
import '../../data/repositories/review_repository.dart';

class ReviewProvider extends ChangeNotifier {
  final IReviewRepository _repository;

  ReviewProvider({required IReviewRepository repository})
    : _repository = repository;

  bool _isSubmitting = false;
  String? _errorMessage;

  bool get isSubmitting => _isSubmitting;
  String? get errorMessage => _errorMessage;

  /// Kirim ulasan dan rating (1-5) dengan validasi batas maksimal 3 foto
  Future<bool> submitReview({
    required String bookingId,
    required int rating,
    required String comment,
    List<String> photos = const [],
  }) async {
    // Validasi aturan
    if (rating < 1 || rating > 5) {
      _errorMessage = 'Rating harus antara 1 sampai 5 bintang.';
      notifyListeners();
      return false;
    }

    if (photos.length > ReviewModel.maxPhotos) {
      _errorMessage = 'Maksimal lampiran adalah ${ReviewModel.maxPhotos} foto.';
      notifyListeners();
      return false;
    }

    _isSubmitting = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final review = ReviewModel(
        id: 'rev-${DateTime.now().millisecondsSinceEpoch}',
        bookingId: bookingId,
        rating: rating,
        comment: comment,
        photoUrls: photos,
        createdAt: DateTime.now(),
      );

      await _repository.submitReview(review);
      return true;
    } catch (e) {
      _errorMessage = 'Gagal mengirim ulasan: $e';
      return false;
    } finally {
      _isSubmitting = false;
      notifyListeners();
    }
  }
}
