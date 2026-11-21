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

    test(
      'Harus bisa membuat booking baru dengan status awal pending',
      () async {
        final newBooking = BookingModel(
          id: 'book-test-01',
          serviceId: 'prod-001',
          serviceTitle: 'Desain UI/UX',
          freelancerName: 'Ahmad Fauzi',
          clientName: 'Client Test',
          clientContact: '0811111111',
          notes: 'Catatan kebutuhan test',
          totalPrice: 500000,
          bookingDate: DateTime.now(),
          status: BookingStatus.pending,
        );

        await repository.createBooking(newBooking);
        final bookings = await repository.getBookings();

        expect(bookings.any((b) => b.id == 'book-test-01'), true);
      },
    );

    test(
      'Freelancer harus bisa mengonfirmasi pesanan (menjadi diterima)',
      () async {
        final provider = BookingProvider(repository: repository);
        await provider.loadBookings();

        final pendingBooking = provider.bookings.firstWhere(
          (b) => b.status == BookingStatus.pending,
        );
        await provider.confirmBooking(pendingBooking.id);

        final updated = provider.allBookings.firstWhere(
          (b) => b.id == pendingBooking.id,
        );
        expect(updated.status, BookingStatus.diterima);
      },
    );

    test('Client hanya bisa membatalkan saat status masih pending', () async {
      final booking = BookingModel(
        id: 'book-cancel-test',
        serviceId: 'prod-001',
        serviceTitle: 'Test',
        freelancerName: 'Freelancer',
        clientName: 'Client',
        clientContact: '081',
        notes: 'Test',
        totalPrice: 100000,
        bookingDate: DateTime.now(),
        status: BookingStatus.pending,
      );
      await repository.createBooking(booking);

      await repository.cancelBookingByClient('book-cancel-test');
      final after = (await repository.getBookings()).firstWhere(
        (b) => b.id == 'book-cancel-test',
      );
      expect(after.status, BookingStatus.dibatalkan);
    });
  });
}
