import 'package:mkarya/features/booking/data/models/booking_model.dart';

class ReportSummaryModel {
  final double totalRevenue;
  final int totalBookings;
  final int completedBookings;
  final int inProgressBookings;
  final int pendingBookings;
  final int cancelledBookings;
  final List<BookingModel> completedList;

  const ReportSummaryModel({
    required this.totalRevenue,
    required this.totalBookings,
    required this.completedBookings,
    required this.inProgressBookings,
    required this.pendingBookings,
    required this.cancelledBookings,
    required this.completedList,
  });

  double get completionRate {
    if (totalBookings == 0) return 0.0;
    return (completedBookings / totalBookings) * 100;
  }
}

