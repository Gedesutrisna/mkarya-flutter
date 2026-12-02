import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_components.dart';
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
  DateTime _selectedDate = DateTime.now().add(const Duration(days: 1));
  TimeOfDay _selectedTime = const TimeOfDay(hour: 10, minute: 0);

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );
    if (picked != null) {
      setState(() => _selectedTime = picked);
    }
  }

  void _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final auth = context.read<AuthProvider>();

    final bookingDateTime = DateTime(
      _selectedDate.year,
      _selectedDate.month,
      _selectedDate.day,
      _selectedTime.hour,
      _selectedTime.minute,
    );

    final booking = BookingModel(
      id: DateTime.now().millisecondsSinceEpoch,
      clientId: auth.currentUser.id,
      clientName: auth.currentUser.name,
      freelancerId: widget.product.freelancerId,
      freelancerName: widget.product.freelancerName,
      serviceId: widget.product.id,
      serviceTitle: widget.product.name,
      totalPrice: widget.product.price,
      bookingDate: bookingDateTime,
      notes: _notesController.text.trim(),
      status: BookingStatus.pending,
    );

    await context.read<BookingProvider>().createBooking(booking);
    if (!mounted) return;
    AppNotification.showSuccess(context, 'Booking berhasil dikirim!');
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Booking Jasa')),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppSkillTag(
                            label: widget.product.category,
                            isSelected: true,
                          ),
                          const SizedBox(height: 10),
                          Text(widget.product.name, style: AppTextStyles.card),
                          const SizedBox(height: 4),
                          Text(
                            'Freelancer: ${widget.product.freelancerName}',
                            style: AppTextStyles.caption,
                          ),
                          const Divider(height: 20, color: AppColors.soft),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Total Biaya', style: AppTextStyles.body),
                              Text(
                                Formatters.currency(widget.product.price),
                                style: AppTextStyles.section,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Jadwal Mulai',
                      style: AppTextStyles.body.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: AppCard(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 12,
                            ),
                            onTap: _pickDate,
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.calendar_today_outlined,
                                  size: 18,
                                  color: AppColors.ink,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    Formatters.date(_selectedDate),
                                    style: AppTextStyles.body,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: AppCard(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 12,
                            ),
                            onTap: _pickTime,
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.access_time,
                                  size: 18,
                                  color: AppColors.ink,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  _selectedTime.format(context),
                                  style: AppTextStyles.body,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    AppInput(
                      label: 'Catatan Kebutuhan',
                      hint:
                          'Jelaskan detail pekerjaan, referensi, atau brief...',
                      controller: _notesController,
                      maxLines: 4,
                      validator: (v) =>
                          v == null || v.trim().isEmpty ? 'Wajib diisi' : null,
                    ),
                  ],
                ),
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
              label: 'Kirim Booking',
              variant: AppButtonVariant.primary,
              onPressed: _submit,
            ),
          ),
        ],
      ),
    );
  }
}
