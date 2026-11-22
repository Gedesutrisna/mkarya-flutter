import 'package:flutter/material.dart';
import '../../../../core/utils/formatters.dart';
import '../../../payment/presentation/screens/fake_payment_screen.dart';
import '../../../review/presentation/screens/create_review_screen.dart';
import '../../data/models/booking_model.dart';

class BookingCard extends StatelessWidget {
  final BookingModel booking;
  final bool isFreelancer;
  final VoidCallback? onCancel;
  final VoidCallback? onConfirm;
  final VoidCallback? onReject;
  final Function(BookingStatus)? onUpdateProgress;

  const BookingCard({
    super.key,
    required this.booking,
    required this.isFreelancer,
    this.onCancel,
    this.onConfirm,
    this.onReject,
    this.onUpdateProgress,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    booking.serviceTitle,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                ),
                Text(
                  booking.status.label,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: _statusColor(booking.status),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              'Klien: ${booking.clientName} | Freelancer: ${booking.freelancerName}',
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
            if (booking.notes.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(
                '"${booking.notes}"',
                style: const TextStyle(
                  fontSize: 12,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
            const Divider(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  Formatters.currency(booking.totalPrice),
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                _buildActions(context),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _statusColor(BookingStatus status) {
    switch (status) {
      case BookingStatus.pending:
        return Colors.orange;
      case BookingStatus.diterima:
      case BookingStatus.dikerjakan:
        return Colors.blue;
      case BookingStatus.selesai:
        return Colors.green;
      case BookingStatus.ditolak:
      case BookingStatus.dibatalkan:
        return Colors.red;
    }
  }

  Widget _buildActions(BuildContext context) {
    if (!isFreelancer) {
      if (booking.status == BookingStatus.pending) {
        return OutlinedButton(onPressed: onCancel, child: const Text('Batal'));
      }
      if (booking.status == BookingStatus.selesai && !booking.isPaid) {
        return ElevatedButton(
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => FakePaymentScreen(booking: booking),
              ),
            );
          },
          child: const Text('Bayar'),
        );
      }
      if (booking.status == BookingStatus.selesai &&
          booking.isPaid &&
          !booking.hasReviewed) {
        return ElevatedButton(
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => CreateReviewScreen(booking: booking),
              ),
            );
          },
          child: const Text('Review'),
        );
      }
    } else {
      if (booking.status == BookingStatus.pending) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            OutlinedButton(onPressed: onReject, child: const Text('Tolak')),
            const SizedBox(width: 8),
            ElevatedButton(onPressed: onConfirm, child: const Text('Terima')),
          ],
        );
      }
      if (booking.status == BookingStatus.diterima) {
        return ElevatedButton(
          onPressed: () => onUpdateProgress?.call(BookingStatus.dikerjakan),
          child: const Text('Kerjakan'),
        );
      }
      if (booking.status == BookingStatus.dikerjakan) {
        return ElevatedButton(
          onPressed: () => onUpdateProgress?.call(BookingStatus.selesai),
          child: const Text('Selesai'),
        );
      }
    }
    return const SizedBox.shrink();
  }
}
