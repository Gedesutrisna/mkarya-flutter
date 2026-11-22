import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../product/data/models/product_model.dart';
import '../../data/models/booking_model.dart';
import '../providers/booking_provider.dart';

class CreateBookingScreen extends StatefulWidget {
  final ProductModel product;

  const CreateBookingScreen({super.key, required this.product});

  @override
  State<CreateBookingScreen> createState() => _CreateBookingScreenState();
}

class _CreateBookingScreenState extends State<CreateBookingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _notesController = TextEditingController();

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  void _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final auth = context.read<AuthProvider>();

    final booking = BookingModel(
      id: DateTime.now().millisecondsSinceEpoch,
      clientId: auth.currentUser.id,
      clientName: auth.currentUser.name,
      freelancerId: widget.product.freelancerId,
      freelancerName: widget.product.freelancerName,
      serviceId: widget.product.id,
      serviceTitle: widget.product.name,
      totalPrice: widget.product.price,
      bookingDate: DateTime.now(),
      notes: _notesController.text.trim(),
      status: BookingStatus.pending,
    );

    await context.read<BookingProvider>().createBooking(booking);
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Booking Jasa')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.product.name,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Freelancer: ${widget.product.freelancerName}',
                style: const TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 16),
              CustomTextField(
                label: 'Catatan Kebutuhan',
                hint: 'Jelaskan instruksi...',
                controller: _notesController,
                maxLines: 3,
                validator: (v) => v == null || v.isEmpty ? 'Wajib diisi' : null,
              ),
              const Spacer(),
              CustomButton(label: 'Kirim Booking', onPressed: _submit),
            ],
          ),
        ),
      ),
    );
  }
}
