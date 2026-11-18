import 'package:flutter_test/flutter_test.dart';
import 'package:mkarya/features/booking/data/models/booking_model.dart';
import 'package:mkarya/features/booking/data/repositories/booking_repository.dart';
import 'package:mkarya/features/booking/presentation/providers/booking_provider.dart';

void main() {
  group('Booking Feature Tests', () {
    late BookingRepository repository;

    setUp(() {
      repository = BookingRepository();
    });

    test('Harus memuat data booking awal', () async {
      final bookings = await repository.getBookings();
      expect(bookings.isNotEmpty, true);
    });

    test('Harus bisa membuat booking baru', () async {
      final newBooking = BookingModel(
        id: 'book-test-01',
        productId: 'prod-001',
        productTitle: 'Desain UI/UX',
        freelancerName: 'Ahmad Fauzi',
        clientName: 'Client Test',
        clientContact: '0811111111',
        clientNotes: 'Catatan kebutuhan test',
        price: 500000,
        bookingDate: DateTime.now(),
        targetCompletionDate: DateTime.now().add(const Duration(days: 3)),
        status: BookingStatus.pending,
      );

      await repository.createBooking(newBooking);
      final bookings = await repository.getBookings();

      expect(bookings.any((b) => b.id == 'book-test-01'), true);
    });

    test('Harus bisa mengubah status booking', () async {
      final provider = BookingProvider(repository: repository);
      await provider.loadBookings();

      final firstBooking = provider.bookings.first;
      await provider.updateStatus(firstBooking.id, BookingStatus.completed);

      final updatedBooking = provider.allBookings.firstWhere((b) => b.id == firstBooking.id);
      expect(updatedBooking.status, BookingStatus.completed);
    });
  });
}

