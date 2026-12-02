import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/app_components.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../data/models/booking_model.dart';
import '../providers/booking_provider.dart';
import '../widgets/booking_card.dart';

class BookingListScreen extends StatelessWidget {
  const BookingListScreen({super.key});

  Future<void> _showRejectDialog(
    BuildContext context,
    BookingProvider provider,
    dynamic bookingId,
  ) async {
    final controller = TextEditingController();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.white,
        title: Text('Tolak Pesanan', style: AppTextStyles.section),
        content: AppInput(
          label: 'Alasan Penolakan (Opsional)',
          hint: 'Contoh: Jadwal sedang penuh',
          controller: controller,
          maxLines: 2,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text('Batal', style: AppTextStyles.button),
          ),
          AppButton(
            label: 'Tolak',
            variant: AppButtonVariant.danger,
            isFullWidth: false,
            height: 40,
            onPressed: () => Navigator.of(ctx).pop(true),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      await provider.updateStatus(
        bookingId,
        BookingStatus.ditolak,
        rejectNote: controller.text.trim(),
      );
      if (context.mounted) {
        AppNotification.showWarning(context, 'Pesanan telah ditolak.');
      }
    }
    controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bookingProvider = context.watch<BookingProvider>();
    final isFreelancer = context.watch<AuthProvider>().isFreelancer;

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppHeader(
            title: isFreelancer ? 'Kelola Booking' : 'Booking Saya',
            subtitle: isFreelancer
                ? 'Konfirmasi dan perbarui progres pesanan masuk'
                : 'Pantau status pesanan dan lakukan pembayaran',
            actions: [
              IconButton(
                onPressed: () => bookingProvider.loadBookings(),
                icon: const Icon(Icons.refresh, color: AppColors.ink),
              ),
            ],
          ),
          SizedBox(
            height: 36,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                AppSkillTag(
                  label: 'Semua',
                  isSelected: bookingProvider.statusFilter == null,
                  onTap: () => bookingProvider.filterByStatus(null),
                ),
                ...BookingStatus.values.map(
                  (s) => Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: AppSkillTag(
                      label: s.label,
                      isSelected: bookingProvider.statusFilter == s,
                      onTap: () => bookingProvider.filterByStatus(s),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: bookingProvider.isLoading
                ? const Center(child: CircularProgressIndicator())
                : bookingProvider.bookings.isEmpty
                ? const AppEmptyState(
                    icon: Icons.receipt_long_outlined,
                    title: 'Belum Ada Booking',
                    description:
                        'Pesanan jasa yang dibuat atau masuk akan tampil di sini.',
                  )
                : RefreshIndicator(
                    onRefresh: bookingProvider.loadBookings,
                    child: ListView.builder(
                      padding: Responsive.pagePadding(
                        context,
                        hasFloatingNav: true,
                        top: 4,
                      ),
                      itemCount: bookingProvider.bookings.length,
                      itemBuilder: (context, index) {
                        final item = bookingProvider.bookings[index];
                        return BookingCard(
                          booking: item,
                          isFreelancer: isFreelancer,
                          onCancel: () async {
                            await bookingProvider.updateStatus(
                              item.id,
                              BookingStatus.dibatalkan,
                            );
                            if (context.mounted) {
                              AppNotification.showWarning(
                                context,
                                'Pesanan dibatalkan.',
                              );
                            }
                          },
                          onConfirm: () async {
                            await bookingProvider.updateStatus(
                              item.id,
                              BookingStatus.diterima,
                            );
                            if (context.mounted) {
                              AppNotification.showSuccess(
                                context,
                                'Pesanan dikonfirmasi!',
                              );
                            }
                          },
                          onReject: () => _showRejectDialog(
                            context,
                            bookingProvider,
                            item.id,
                          ),
                          onUpdateProgress: (status) async {
                            await bookingProvider.updateStatus(item.id, status);
                            if (context.mounted) {
                              AppNotification.showSuccess(
                                context,
                                'Status diperbarui menjadi ${status.label}.',
                              );
                            }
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
}
