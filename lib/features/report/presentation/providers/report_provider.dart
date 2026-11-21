import 'package:flutter/foundation.dart';
import 'package:mkarya/features/booking/data/models/booking_model.dart';
import 'package:mkarya/features/booking/data/repositories/booking_repository.dart';
import '../../data/models/report_model.dart';

class ReportProvider extends ChangeNotifier {
  final IBookingRepository _bookingRepository;

  ReportProvider({required IBookingRepository bookingRepository})
    : _bookingRepository = bookingRepository {
    generateReport();
  }

  bool _isLoading = false;
  ReportSummaryModel? _summary;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  ReportSummaryModel? get summary => _summary;
  String? get errorMessage => _errorMessage;

  /// Rekap data transaksi:
  /// - Total pendapatan freelancer
  /// - Jumlah pesanan selesai vs dibatalkan
  /// - Riwayat transaksi client
  Future<void> generateReport() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final bookings = await _bookingRepository.getBookings();

      double revenue = 0;
      int completed = 0;
      int active = 0;
      int pending = 0;
      int cancelled = 0;
      int rejected = 0;
      final List<BookingModel> completedItems = [];

      for (final b in bookings) {
        switch (b.status) {
          case BookingStatus.selesai:
            if (b.isPaid) {
              revenue += b.totalPrice;
            }
            completed++;
            completedItems.add(b);
            break;
          case BookingStatus.dikerjakan:
          case BookingStatus.diterima:
            active++;
            break;
          case BookingStatus.pending:
            pending++;
            break;
          case BookingStatus.dibatalkan:
            cancelled++;
            break;
          case BookingStatus.ditolak:
            rejected++;
            break;
        }
      }

      _summary = ReportSummaryModel(
        totalRevenue: revenue,
        totalBookings: bookings.length,
        completedBookings: completed,
        activeBookings: active,
        pendingBookings: pending,
        cancelledBookings: cancelled,
        rejectedBookings: rejected,
        completedList: completedItems,
        clientTransactionHistory: bookings,
      );
    } catch (e) {
      _errorMessage = 'Gagal membuat laporan: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
