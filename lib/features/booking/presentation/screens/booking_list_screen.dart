import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../data/models/booking_model.dart';
import '../providers/booking_provider.dart';
import '../widgets/booking_card.dart';

class BookingListScreen extends StatelessWidget {
  const BookingListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bookingProvider = context.watch<BookingProvider>();
    final isFreelancer = context.watch<AuthProvider>().isFreelancer;

    return Scaffold(
      appBar: AppBar(
        title: Text(isFreelancer ? 'Kelola Booking' : 'Booking Saya'),
      ),
      body: Column(
        children: [
          SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                ChoiceChip(
                  label: const Text('Semua'),
                  selected: bookingProvider.statusFilter == null,
                  onSelected: (_) => bookingProvider.filterByStatus(null),
                ),
                ...BookingStatus.values.map(
                  (s) => Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: ChoiceChip(
                      label: Text(s.label),
                      selected: bookingProvider.statusFilter == s,
                      onSelected: (_) => bookingProvider.filterByStatus(s),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: bookingProvider.isLoading
                ? const Center(child: CircularProgressIndicator())
                : bookingProvider.bookings.isEmpty
                ? const EmptyState(message: 'Belum ada booking.')
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: bookingProvider.bookings.length,
                    itemBuilder: (context, index) {
                      final item = bookingProvider.bookings[index];
                      return BookingCard(
                        booking: item,
                        isFreelancer: isFreelancer,
                        onCancel: () => bookingProvider.updateStatus(
                          item.id,
                          BookingStatus.dibatalkan,
                        ),
                        onConfirm: () => bookingProvider.updateStatus(
                          item.id,
                          BookingStatus.diterima,
                        ),
                        onReject: () => bookingProvider.updateStatus(
                          item.id,
                          BookingStatus.ditolak,
                        ),
                        onUpdateProgress: (status) =>
                            bookingProvider.updateStatus(item.id, status),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
