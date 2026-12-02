import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_components.dart';
import '../../../booking/data/models/booking_model.dart';
import '../../../booking/presentation/providers/booking_provider.dart';
import '../../data/models/payment_model.dart';
import '../providers/payment_provider.dart';

class FakePaymentScreen extends StatefulWidget {
  final BookingModel booking;

  const FakePaymentScreen({super.key, required this.booking});

  @override
  State<FakePaymentScreen> createState() => _FakePaymentScreenState();
}

class _FakePaymentScreenState extends State<FakePaymentScreen> {
  FakePaymentMethod _method = FakePaymentMethod.bankTransfer;

  void _pay() async {
    final payProvider = context.read<PaymentProvider>();
    final success = await payProvider.processFakePayment(
      bookingId: widget.booking.id.toString(),
      amount: widget.booking.totalPrice,
      method: _method,
    );
    if (success && mounted) {
      await context.read<BookingProvider>().markPaid(widget.booking.id);
      if (mounted) {
        AppNotification.showSuccess(
          context,
          'Pembayaran berhasil! Status pesanan sekarang Lunas.',
        );
        Navigator.of(context).pop();
      }
    } else if (mounted && payProvider.errorMessage != null) {
      AppNotification.showError(context, payProvider.errorMessage!);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isProcessing = context.watch<PaymentProvider>().isProcessing;

    return Scaffold(
      appBar: AppBar(title: const Text('Pembayaran')),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Ringkasan Tagihan', style: AppTextStyles.caption),
                        const SizedBox(height: 6),
                        Text(
                          widget.booking.serviceTitle,
                          style: AppTextStyles.card,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Freelancer: ${widget.booking.freelancerName}',
                          style: AppTextStyles.caption,
                        ),
                        const Divider(height: 20, color: AppColors.soft),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Total Bayar', style: AppTextStyles.body),
                            Text(
                              Formatters.currency(widget.booking.totalPrice),
                              style: AppTextStyles.section,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text('Metode Pembayaran', style: AppTextStyles.section),
                  const SizedBox(height: 4),
                  Text(
                    'Simulasi pembayaran instan (tanpa transaksi asli)',
                    style: AppTextStyles.caption,
                  ),
                  const SizedBox(height: 12),
                  _buildMethodOption(
                    method: FakePaymentMethod.bankTransfer,
                    title: 'Transfer Bank',
                    subtitle: 'Virtual Account BCA / Mandiri / BNI',
                    icon: Icons.account_balance_outlined,
                  ),
                  const SizedBox(height: 10),
                  _buildMethodOption(
                    method: FakePaymentMethod.eWallet,
                    title: 'E-Wallet',
                    subtitle: 'GoPay / OVO / DANA / ShopeePay',
                    icon: Icons.account_balance_wallet_outlined,
                  ),
                ],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: AppColors.white,
              border: Border(top: BorderSide(color: AppColors.soft)),
            ),
            child: AppButton(
              label: isProcessing ? 'Memproses...' : 'Bayar Sekarang',
              variant: AppButtonVariant.primary,
              onPressed: isProcessing ? null : _pay,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMethodOption({
    required FakePaymentMethod method,
    required String title,
    required String subtitle,
    required IconData icon,
  }) {
    final isSelected = _method == method;
    return GestureDetector(
      onTap: () => setState(() => _method = method),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.soft : AppColors.white,
          borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
          border: Border.all(
            color: isSelected ? AppColors.ink : AppColors.soft,
            width: isSelected ? 1.5 : 1.2,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.lime : AppColors.bg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: AppColors.ink, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTextStyles.card),
                  const SizedBox(height: 2),
                  Text(subtitle, style: AppTextStyles.caption),
                ],
              ),
            ),
            Icon(
              isSelected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
              color: AppColors.ink,
            ),
          ],
        ),
      ),
    );
  }
}
