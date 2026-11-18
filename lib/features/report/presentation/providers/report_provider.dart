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

  Future<void> generateReport() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final bookings = await _bookingRepository.getBookings();

      double revenue = 0;
      int completed = 0;
      int inProgress = 0;
      int pending = 0;
      int cancelled = 0;
      final List<BookingModel> completedItems = [];

      for (final b in bookings) {
        switch (b.status) {
          case BookingStatus.completed:
            revenue += b.price;
            completed++;
            completedItems.add(b);
            break;
          case BookingStatus.inProgress:
            inProgress++;
            break;
          case BookingStatus.pending:
            pending++;
            break;
          case BookingStatus.cancelled:
            cancelled++;
            break;
        }
      }

      _summary = ReportSummaryModel(
        totalRevenue: revenue,
        totalBookings: bookings.length,
        completedBookings: completed,
        inProgressBookings: inProgress,
        pendingBookings: pending,
        cancelledBookings: cancelled,
        completedList: completedItems,
      );
    } catch (e) {
      _errorMessage = 'Gagal membuat laporan: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}

