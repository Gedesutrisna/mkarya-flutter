import 'package:flutter/foundation.dart';
import '../../data/models/booking_model.dart';
import '../../data/repositories/booking_repository.dart';

class BookingProvider extends ChangeNotifier {
  final IBookingRepository _repository;

  BookingProvider({required IBookingRepository repository})
    : _repository = repository {
    loadBookings();
  }

  List<BookingModel> _bookings = [];
  bool _isLoading = false;
  BookingStatus? _filter;

  List<BookingModel> get bookings {
    if (_filter == null) return _bookings;
    return _bookings.where((b) => b.status == _filter).toList();
  }

  List<BookingModel> get allBookings => _bookings;
  bool get isLoading => _isLoading;
  BookingStatus? get statusFilter => _filter;

  Future<void> loadBookings() async {
    _isLoading = true;
    notifyListeners();
    _bookings = await _repository.getBookings();
    _isLoading = false;
    notifyListeners();
  }

  void filterByStatus(BookingStatus? status) {
    _filter = status;
    notifyListeners();
  }

  Future<bool> createBooking(BookingModel booking) async {
    await _repository.createBooking(booking);
    await loadBookings();
    return true;
  }

  Future<void> updateStatus(
    dynamic id,
    BookingStatus status, {
    String? rejectNote,
  }) async {
    await _repository.updateStatus(id, status, rejectNote: rejectNote);
    await loadBookings();
  }

  Future<void> confirmBooking(dynamic id) =>
      updateStatus(id, BookingStatus.diterima);
  Future<void> cancelBooking(dynamic id) =>
      updateStatus(id, BookingStatus.dibatalkan);

  Future<void> markPaid(dynamic id) async {
    await _repository.markPaid(id);
    await loadBookings();
  }

  Future<void> markReviewed(dynamic id) async {
    await _repository.markReviewed(id);
    await loadBookings();
  }
}
