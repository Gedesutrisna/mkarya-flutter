import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../data/models/product_model.dart';
import '../providers/product_provider.dart';

class ProductFormScreen extends StatefulWidget {
  const ProductFormScreen({super.key});

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();
  final _deliveryTimeController = TextEditingController();
  final _freelancerController = TextEditingController();

  String _selectedCategory = 'Design';
  final List<String> _categories = [
    'Design',
    'Web Dev',
    'Mobile Dev',
    'Writing',
    'Marketing',
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _deliveryTimeController.dispose();
    _freelancerController.dispose();
    super.dispose();
  }

  void _submitProduct() async {
    if (!_formKey.currentState!.validate()) return;

    final price = double.tryParse(_priceController.text.trim()) ?? 0;
    final deliveryDays = int.tryParse(_deliveryTimeController.text.trim()) ?? 1;

    final newProduct = ProductModel(
      id: 'prod-${const Uuid().v4().substring(0, 8)}',
      title: _titleController.text.trim(),
      category: _selectedCategory,
      description: _descriptionController.text.trim(),
      price: price,
      deliveryTimeDays: deliveryDays,
      freelancerName: _freelancerController.text.trim(),
      rating: 5.0,
      createdAt: DateTime.now(),
    );

    final success = await context.read<ProductProvider>().addProduct(newProduct);

    if (mounted) {
      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Jasa / Produk freelancer berhasil dipublikasikan!'),
            backgroundColor: Color(0xFF10B981),
          ),
        );
        Navigator.of(context).pop();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Gagal menambahkan produk. Coba lagi.'),
            backgroundColor: Color(0xFFEF4444),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProductProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Input Jasa / Produk'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomTextField(
                label: 'Nama Freelancer',
                hint: 'Contoh: Budi Santoso',
                controller: _freelancerController,
                validator: (val) {
                  if (val == null || val.trim().isEmpty) {
                    return 'Nama freelancer wajib diisi';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              CustomTextField(
                label: 'Judul Jasa / Layanan',
                hint: 'Contoh: Pembuatan Aplikasi Flutter Mobile',
                controller: _titleController,
                validator: (val) {
                  if (val == null || val.trim().isEmpty) {
                    return 'Judul jasa wajib diisi';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              const Text(
                'Kategori Layanan',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF334155),
                ),
              ),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFFCBD5E1)),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _selectedCategory,
                    isExpanded: true,
                    items: _categories.map((cat) {
                      return DropdownMenuItem(
                        value: cat,
                        child: Text(cat),
                      );
                    }).toList(),
                    onChanged: (val) {
                      if (val != null) {
                        setState(() => _selectedCategory = val);
                      }
                    },
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      label: 'Harga (Rp)',
                      hint: 'Contoh: 500000',
                      controller: _priceController,
                      keyboardType: TextInputType.number,
                      validator: (val) {
                        if (val == null || val.trim().isEmpty) {
                          return 'Harga wajib diisi';
                        }
                        if (double.tryParse(val) == null || double.parse(val) <= 0) {
                          return 'Harga tidak valid';
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: CustomTextField(
                      label: 'Estimasi (Hari)',
                      hint: 'Contoh: 3',
                      controller: _deliveryTimeController,
                      keyboardType: TextInputType.number,
                      validator: (val) {
                        if (val == null || val.trim().isEmpty) {
                          return 'Hari wajib diisi';
                        }
                        if (int.tryParse(val) == null || int.parse(val) <= 0) {
                          return 'Hari tidak valid';
                        }
                        return null;
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              CustomTextField(
                label: 'Deskripsi Lengkap',
                hint: 'Jelaskan apa saja yang didapatkan klien, proses pengerjaan, dll...',
                controller: _descriptionController,
                maxLines: 4,
                validator: (val) {
                  if (val == null || val.trim().isEmpty) {
                    return 'Deskripsi wajib diisi';
                  }
                  if (val.trim().length < 10) {
                    return 'Deskripsi minimal 10 karakter';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 30),
              CustomButton(
                label: 'Publikasikan Jasa',
                icon: Icons.check_circle_outline,
                isLoading: provider.isLoading,
                onPressed: _submitProduct,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

