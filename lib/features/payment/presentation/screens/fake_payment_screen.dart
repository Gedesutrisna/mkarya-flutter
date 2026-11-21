import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/custom_button.dart';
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
      bookingId: widget.booking.id,
      amount: widget.booking.totalPrice,
      method: _method,
    );
    if (success && mounted) {
      await context.read<BookingProvider>().markPaid(widget.booking.id);
      if (mounted) Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Simulasi Pembayaran')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.booking.serviceTitle,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Text(
              'Total: ${Formatters.currency(widget.booking.totalPrice)}',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 16),
            RadioListTile<FakePaymentMethod>(
              title: const Text('Transfer Bank'),
              value: FakePaymentMethod.bankTransfer,
              groupValue: _method,
              onChanged: (v) => setState(() => _method = v!),
            ),
            RadioListTile<FakePaymentMethod>(
              title: const Text('E-Wallet'),
              value: FakePaymentMethod.eWallet,
              groupValue: _method,
              onChanged: (v) => setState(() => _method = v!),
            ),
            const Spacer(),
            CustomButton(label: 'Bayar Sekarang', onPressed: _pay),
          ],
        ),
      ),
    );
  }
}
