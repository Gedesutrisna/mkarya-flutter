import 'package:flutter/material.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_components.dart';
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
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    booking.serviceTitle,
                    style: AppTextStyles.card,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                AppStatusChip(
                  label: booking.status.label,
                  type: _statusType(booking.status),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(
                  Icons.calendar_today_outlined,
                  size: 14,
                  color: AppColors.muted,
                ),
                const SizedBox(width: 6),
                Text(
                  Formatters.date(booking.bookingDate),
                  style: AppTextStyles.caption,
                ),
                if (booking.status == BookingStatus.selesai) ...[
                  const SizedBox(width: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: booking.isPaid ? AppColors.soft : AppColors.bg,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      booking.isPaid ? 'Lunas' : 'Belum Lunas',
                      style: AppTextStyles.caption.copyWith(
                        color: booking.isPaid
                            ? AppColors.ink
                            : AppColors.danger,
                        fontWeight: FontWeight.w600,
                        fontSize: 11,
                      ),
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 6),
            Text(
              'Klien: ${booking.clientName} • Freelancer: ${booking.freelancerName}',
              style: AppTextStyles.caption,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            if (booking.notes.isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(
                '"${booking.notes}"',
                style: AppTextStyles.caption.copyWith(
                  fontStyle: FontStyle.italic,
                  color: AppColors.ink,
                ),
              ),
            ],
            if (booking.status == BookingStatus.ditolak &&
                booking.rejectNote != null &&
                booking.rejectNote!.isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(
                'Alasan penolakan: ${booking.rejectNote}',
                style: AppTextStyles.caption.copyWith(color: AppColors.danger),
              ),
            ],
            const Divider(height: 20, color: AppColors.soft),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Total Biaya', style: AppTextStyles.caption),
                      Text(
                        Formatters.currency(booking.totalPrice),
                        style: AppTextStyles.card,
                      ),
                    ],
                  ),
                ),
                _buildActions(context),
              ],
            ),
          ],
        ),
      ),
    );
  }

  AppStatusType _statusType(BookingStatus status) {
    switch (status) {
      case BookingStatus.pending:
        return AppStatusType.pending;
      case BookingStatus.diterima:
      case BookingStatus.dikerjakan:
        return AppStatusType.active;
      case BookingStatus.selesai:
        return AppStatusType.completed;
      case BookingStatus.ditolak:
      case BookingStatus.dibatalkan:
        return AppStatusType.cancelled;
    }
  }

  Widget _buildActions(BuildContext context) {
    if (!isFreelancer) {
      if (booking.status == BookingStatus.pending) {
        return AppButton(
          label: 'Batal',
          variant: AppButtonVariant.outlined,
          isFullWidth: false,
          height: 38,
          onPressed: onCancel,
        );
      }
      if (booking.status == BookingStatus.selesai && !booking.isPaid) {
        return AppButton(
          label: 'Bayar',
          variant: AppButtonVariant.primary,
          isFullWidth: false,
          height: 38,
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => FakePaymentScreen(booking: booking),
              ),
            );
          },
        );
      }
      if (booking.status == BookingStatus.selesai &&
          booking.isPaid &&
          !booking.hasReviewed) {
        return AppButton(
          label: 'Beri Review',
          variant: AppButtonVariant.secondary,
          isFullWidth: false,
          height: 38,
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => CreateReviewScreen(booking: booking),
              ),
            );
          },
        );
      }
    } else {
      if (booking.status == BookingStatus.pending) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppButton(
              label: 'Tolak',
              variant: AppButtonVariant.outlined,
              isFullWidth: false,
              height: 38,
              onPressed: onReject,
            ),
            const SizedBox(width: 8),
            AppButton(
              label: 'Konfirmasi',
              variant: AppButtonVariant.primary,
              isFullWidth: false,
              height: 38,
              onPressed: onConfirm,
            ),
          ],
        );
      }
      if (booking.status == BookingStatus.diterima) {
        return AppButton(
          label: 'Kerjakan',
          variant: AppButtonVariant.primary,
          isFullWidth: false,
          height: 38,
          onPressed: () => onUpdateProgress?.call(BookingStatus.dikerjakan),
        );
      }
      if (booking.status == BookingStatus.dikerjakan) {
        return AppButton(
          label: 'Selesai',
          variant: AppButtonVariant.primary,
          isFullWidth: false,
          height: 38,
          onPressed: () => onUpdateProgress?.call(BookingStatus.selesai),
        );
      }
    }
    return const SizedBox.shrink();
  }
}
