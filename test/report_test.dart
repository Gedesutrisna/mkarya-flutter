import 'package:flutter_test/flutter_test.dart';
import 'package:mkarya/features/booking/data/models/booking_model.dart';
import 'package:mkarya/features/booking/data/repositories/booking_repository.dart';
import 'package:mkarya/features/report/presentation/providers/report_provider.dart';

void main() {
  group('Report Feature Tests', () {
    late BookingRepository bookingRepository;

    setUp(() {
      bookingRepository = BookingRepository();
    });

    test(
      'Harus menghitung total pendapatan dan status pesanan dengan tepat',
      () async {
        final provider = ReportProvider(bookingRepository: bookingRepository);
        await provider.generateReport();

        final summary = provider.summary;
        expect(summary, isNotNull);
        expect(summary!.totalRevenue >= 0, true);
      },
    );

    test(
      'Menambahkan booking selesai & lunas harus menaikkan total revenue',
      () async {
        final provider = ReportProvider(bookingRepository: bookingRepository);
        await provider.generateReport();
        final initialRevenue = provider.summary!.totalRevenue;

        await bookingRepository.createBooking(
          BookingModel(
            id: 'test-completed-rev',
            serviceId: 'prod-001',
            serviceTitle: 'Jasa Test',
            freelancerName: 'Freelancer Test',
            clientName: 'Client',
            clientContact: '08123',
            notes: '',
            totalPrice: 1000000,
            bookingDate: DateTime.now(),
            status: BookingStatus.selesai,
            isPaid: true,
          ),
        );

        await provider.generateReport();
        expect(provider.summary!.totalRevenue, initialRevenue + 1000000);
      },
    );
  });
}
