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
  String? _errorMessage;
  BookingStatus? _statusFilter;

  List<BookingModel> get bookings {
    if (_statusFilter == null) return _bookings;
    return _bookings.where((b) => b.status == _statusFilter).toList();
  }

  List<BookingModel> get allBookings => List.unmodifiable(_bookings);
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  BookingStatus? get statusFilter => _statusFilter;

  Future<void> loadBookings() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _bookings = await _repository.getBookings();
    } catch (e) {
      _errorMessage = 'Gagal memuat booking: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void filterByStatus(BookingStatus? status) {
    _statusFilter = status;
    notifyListeners();
  }

  Future<bool> createBooking(BookingModel booking) async {
    _isLoading = true;
    notifyListeners();

    try {
      await _repository.createBooking(booking);
      await loadBookings();
      return true;
    } catch (e) {
      _errorMessage = 'Gagal membuat booking: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateStatus(String bookingId, BookingStatus newStatus) async {
    try {
      await _repository.updateBookingStatus(bookingId, newStatus);
      await loadBookings();
      return true;
    } catch (e) {
      _errorMessage = 'Gagal memperbarui status: $e';
      notifyListeners();
      return false;
    }
  }
}

