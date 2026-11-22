import '../models/booking_model.dart';

abstract class IBookingRepository {
  Future<List<BookingModel>> getBookings();
  Future<void> createBooking(BookingModel booking);
  Future<void> updateStatus(
    dynamic bookingId,
    BookingStatus status, {
    String? rejectNote,
  });
  Future<void> markPaid(dynamic bookingId);
  Future<void> markReviewed(dynamic bookingId);
}

class BookingRepository implements IBookingRepository {
  final List<BookingModel> _bookings = [
    BookingModel(
      id: 1,
      clientName: 'Budi Santoso',
      freelancerName: 'Ahmad Fauzi',
      serviceId: 1,
      serviceTitle: 'Desain UI/UX Mobile App',
      totalPrice: 750000,
      bookingDate: DateTime.now().subtract(const Duration(days: 2)),
      notes: 'Desain aplikasi fintech.',
      status: BookingStatus.selesai,
      isPaid: true,
    ),
    BookingModel(
      id: 2,
      clientName: 'Budi Santoso',
      freelancerName: 'Ahmad Fauzi',
      serviceId: 2,
      serviceTitle: 'Pembuatan Landing Page',
      totalPrice: 1200000,
      bookingDate: DateTime.now().subtract(const Duration(days: 1)),
      notes: 'Landing page portofolio.',
      status: BookingStatus.pending,
    ),
  ];

  @override
  Future<List<BookingModel>> getBookings() async {
    return List.unmodifiable(_bookings);
  }

  @override
  Future<void> createBooking(BookingModel booking) async {
    _bookings.insert(0, booking);
  }

  @override
  Future<void> updateStatus(
    dynamic bookingId,
    BookingStatus status, {
    String? rejectNote,
  }) async {
    final i = _bookings.indexWhere((b) => b.id == bookingId);
    if (i != -1) {
      _bookings[i] = _bookings[i].copyWith(
        status: status,
        rejectNote: rejectNote,
      );
    }
  }

  Future<void> cancelBookingByClient(dynamic bookingId) =>
      updateStatus(bookingId, BookingStatus.dibatalkan);

  @override
  Future<void> markPaid(dynamic bookingId) async {
    final i = _bookings.indexWhere((b) => b.id == bookingId);
    if (i != -1) _bookings[i] = _bookings[i].copyWith(isPaid: true);
  }

  @override
  Future<void> markReviewed(dynamic bookingId) async {
    final i = _bookings.indexWhere((b) => b.id == bookingId);
    if (i != -1) _bookings[i] = _bookings[i].copyWith(hasReviewed: true);
  }
}
