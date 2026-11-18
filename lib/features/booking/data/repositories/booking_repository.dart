import '../models/booking_model.dart';

abstract class IBookingRepository {
  Future<List<BookingModel>> getBookings();
  Future<void> createBooking(BookingModel booking);
  Future<void> updateBookingStatus(String bookingId, BookingStatus newStatus);
}

class BookingRepository implements IBookingRepository {
  final List<BookingModel> _bookings = [
    BookingModel(
      id: 'book-101',
      productId: 'prod-001',
      productTitle: 'Desain UI/UX Mobile App Modern',
      freelancerName: 'Ahmad Fauzi',
      clientName: 'PT Inovasi Digital',
      clientContact: '081234567890',
      clientNotes: 'Mohon fokus pada desain e-commerce dengan warna hijau tosca.',
      price: 750000,
      bookingDate: DateTime.now().subtract(const Duration(days: 4)),
      targetCompletionDate: DateTime.now().add(const Duration(days: 1)),
      status: BookingStatus.completed,
    ),
    BookingModel(
      id: 'book-102',
      productId: 'prod-002',
      productTitle: 'Pembuatan Website Landing Page Responsif',
      freelancerName: 'Rian Pratama',
      clientName: 'Coffee Shop Senja',
      clientContact: '085678901234',
      clientNotes: 'Butuh halaman menu dan integrasi link WhatsApp pemesanan.',
      price: 1200000,
      bookingDate: DateTime.now().subtract(const Duration(days: 2)),
      targetCompletionDate: DateTime.now().add(const Duration(days: 5)),
      status: BookingStatus.inProgress,
    ),
    BookingModel(
      id: 'book-103',
      productId: 'prod-003',
      productTitle: 'Optimasi & Bug Fix Flutter Mobile',
      freelancerName: 'Dina Kusuma',
      clientName: 'Startup Edukasi Pintar',
      clientContact: '087812345678',
      clientNotes: 'Ada error pada parsing JSON state management.',
      price: 500000,
      bookingDate: DateTime.now().subtract(const Duration(hours: 6)),
      targetCompletionDate: DateTime.now().add(const Duration(days: 2)),
      status: BookingStatus.pending,
    ),
  ];

  @override
  Future<List<BookingModel>> getBookings() async {
    await Future.delayed(const Duration(milliseconds: 100));
    return List.unmodifiable(_bookings);
  }

  @override
  Future<void> createBooking(BookingModel booking) async {
    await Future.delayed(const Duration(milliseconds: 100));
    _bookings.insert(0, booking);
  }

  @override
  Future<void> updateBookingStatus(String bookingId, BookingStatus newStatus) async {
    await Future.delayed(const Duration(milliseconds: 100));
    final index = _bookings.indexWhere((b) => b.id == bookingId);
    if (index != -1) {
      _bookings[index] = _bookings[index].copyWith(status: newStatus);
    }
  }
}

