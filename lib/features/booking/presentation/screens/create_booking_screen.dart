import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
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
  final _clientNameController = TextEditingController();
  final _clientContactController = TextEditingController();
  final _clientNotesController = TextEditingController();

  late DateTime _targetDate;

  @override
  void initState() {
    super.initState();
    _targetDate = DateTime.now().add(Duration(days: widget.product.deliveryTimeDays));
  }

  @override
  void dispose() {
    _clientNameController.dispose();
    _clientContactController.dispose();
    _clientNotesController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _targetDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() => _targetDate = picked);
    }
  }

  void _submitBooking() async {
    if (!_formKey.currentState!.validate()) return;

    final newBooking = BookingModel(
      id: 'book-${const Uuid().v4().substring(0, 8)}',
      productId: widget.product.id,
      productTitle: widget.product.title,
      freelancerName: widget.product.freelancerName,
      clientName: _clientNameController.text.trim(),
      clientContact: _clientContactController.text.trim(),
      clientNotes: _clientNotesController.text.trim(),
      price: widget.product.price,
      bookingDate: DateTime.now(),
      targetCompletionDate: _targetDate,
      status: BookingStatus.pending,
    );

    final success = await context.read<BookingProvider>().createBooking(newBooking);

    if (mounted) {
      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Pemesanan / Booking jasa berhasil dibuat!'),
            backgroundColor: Color(0xFF10B981),
          ),
        );
        Navigator.of(context).pop();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Gagal membuat booking. Coba lagi.'),
            backgroundColor: Color(0xFFEF4444),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<BookingProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Pemesanan Jasa'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Product Preview Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.2),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.product.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Freelancer: ${widget.product.freelancerName}',
                      style: const TextStyle(fontSize: 13, color: Color(0xFF64748B)),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Biaya Pemesanan:', style: TextStyle(fontSize: 13)),
                        Text(
                          Formatters.currency(widget.product.price),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              CustomTextField(
                label: 'Nama Klien / Perusahaan',
                hint: 'Contoh: PT Harapan Jaya',
                controller: _clientNameController,
                validator: (val) {
                  if (val == null || val.trim().isEmpty) {
                    return 'Nama klien wajib diisi';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              CustomTextField(
                label: 'No. WhatsApp / Kontak Klien',
                hint: 'Contoh: 081234567890',
                controller: _clientContactController,
                keyboardType: TextInputType.phone,
                validator: (val) {
                  if (val == null || val.trim().isEmpty) {
                    return 'Kontak wajib diisi';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Target Selesai Pekerjaan',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF334155),
                    ),
                  ),
                  const SizedBox(height: 6),
                  InkWell(
                    onTap: _pickDate,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: const Color(0xFFCBD5E1)),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.calendar_today, size: 18, color: Color(0xFF64748B)),
                          const SizedBox(width: 10),
                          Text(
                            Formatters.date(_targetDate),
                            style: const TextStyle(fontSize: 14, color: Color(0xFF334155)),
                          ),
                          const Spacer(),
                          const Text(
                            'Pilih Tanggal',
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF1E3A8A),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              CustomTextField(
                label: 'Catatan / Kebutuhan Tambahan',
                hint: 'Tuliskan preferensi gaya, link referensi, atau instruksi khusus...',
                controller: _clientNotesController,
                maxLines: 3,
              ),
              const SizedBox(height: 30),

              CustomButton(
                label: 'Konfirmasi & Kirim Pesanan',
                icon: Icons.check,
                isLoading: provider.isLoading,
                onPressed: _submitBooking,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

