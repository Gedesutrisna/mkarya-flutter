import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../data/models/booking_model.dart';
import '../providers/booking_provider.dart';
import '../widgets/booking_card.dart';

class BookingListScreen extends StatelessWidget {
  const BookingListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<BookingProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Pemesanan (Booking)'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Segarkan',
            onPressed: () => provider.loadBookings(),
          ),
        ],
      ),
      body: Column(
        children: [
          // Status Filter Tabs
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                _buildFilterChip(context, 'Semua', null, provider.statusFilter == null),
                const SizedBox(width: 8),
                _buildFilterChip(
                  context,
                  'Menunggu',
                  BookingStatus.pending,
                  provider.statusFilter == BookingStatus.pending,
                ),
                const SizedBox(width: 8),
                _buildFilterChip(
                  context,
                  'Diproses',
                  BookingStatus.inProgress,
                  provider.statusFilter == BookingStatus.inProgress,
                ),
                const SizedBox(width: 8),
                _buildFilterChip(
                  context,
                  'Selesai',
                  BookingStatus.completed,
                  provider.statusFilter == BookingStatus.completed,
                ),
                const SizedBox(width: 8),
                _buildFilterChip(
                  context,
                  'Dibatalkan',
                  BookingStatus.cancelled,
                  provider.statusFilter == BookingStatus.cancelled,
                ),
              ],
            ),
          ),

          // List of Bookings
          Expanded(
            child: provider.isLoading
                ? const Center(child: CircularProgressIndicator())
                : provider.bookings.isEmpty
                    ? const EmptyState(
                        icon: Icons.calendar_today_outlined,
                        title: 'Belum Ada Pemesanan',
                        message: 'Pemesanan jasa akan muncul di sini sesuai status yang dipilih.',
                      )
                    : RefreshIndicator(
                        onRefresh: () => provider.loadBookings(),
                        child: ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          itemCount: provider.bookings.length,
                          itemBuilder: (context, index) {
                            final booking = provider.bookings[index];
                            return BookingCard(
                              booking: booking,
                              onStatusChanged: (newStatus) {
                                provider.updateStatus(booking.id, newStatus);
                              },
                            );
                          },
                        ),
                      ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(
    BuildContext context,
    String label,
    BookingStatus? status,
    bool isSelected,
  ) {
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) {
        context.read<BookingProvider>().filterByStatus(status);
      },
      selectedColor: Theme.of(context).colorScheme.primary,
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : const Color(0xFF475569),
        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
      ),
    );
  }
}

