import 'package:mkarya/features/booking/data/models/booking_model.dart';

class ReportSummaryModel {
  final double totalRevenue;
  final int totalBookings;
  final int completedBookings;
  final int activeBookings; // Dikerjakan & Diterima
  final int pendingBookings;
  final int cancelledBookings;
  final int rejectedBookings;
  final List<BookingModel> completedList;
  final List<BookingModel> clientTransactionHistory;

  const ReportSummaryModel({
    required this.totalRevenue,
    required this.totalBookings,
    required this.completedBookings,
    required this.activeBookings,
    required this.pendingBookings,
    required this.cancelledBookings,
    required this.rejectedBookings,
    required this.completedList,
    required this.clientTransactionHistory,
  });

  double get completionRate {
    if (totalBookings == 0) return 0.0;
    return (completedBookings / totalBookings) * 100;
  }
}
