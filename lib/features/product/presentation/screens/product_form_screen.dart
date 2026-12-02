import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/app_components.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../data/models/product_model.dart';
import '../providers/product_provider.dart';

class ProductFormScreen extends StatefulWidget {
  const ProductFormScreen({super.key});

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descController = TextEditingController();
  final _priceController = TextEditingController();
  final _daysController = TextEditingController();
  final _photoUrlController = TextEditingController();

  final List<String> _categories = const [
    'Design',
    'Web Dev',
    'Mobile Dev',
    'Writing',
    'Marketing',
  ];

  String _category = 'Design';
  final List<String> _photos = [];

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    _priceController.dispose();
    _daysController.dispose();
    _photoUrlController.dispose();
    super.dispose();
  }

  void _addPhoto() {
    final url = _photoUrlController.text.trim();
    if (url.isEmpty) return;
    setState(() {
      _photos.add(url);
      _photoUrlController.clear();
    });
  }

  void _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final auth = context.read<AuthProvider>();

    final product = ProductModel(
      id: DateTime.now().millisecondsSinceEpoch,
      freelancerId: auth.currentUser.id,
      freelancerName: auth.currentUser.name,
      name: _nameController.text.trim(),
      category: _category,
      description: _descController.text.trim(),
      price: double.tryParse(_priceController.text) ?? 0,
      estimatedDays: int.tryParse(_daysController.text) ?? 1,
      photos: List.of(_photos),
      createdAt: DateTime.now(),
    );

    await context.read<ProductProvider>().addProduct(product);
    if (!mounted) return;

    AppNotification.showSuccess(context, 'Jasa berhasil ditambahkan!');
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    } else {
      _nameController.clear();
      _descController.clear();
      _priceController.clear();
      _daysController.clear();
      setState(() {
        _photos.clear();
        _category = 'Design';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final canPop = Navigator.of(context).canPop();

    return Scaffold(
      appBar: canPop ? AppBar(title: const Text('Input Jasa')) : null,
      body: SingleChildScrollView(
        padding: Responsive.pagePadding(
          context,
          hasFloatingNav: !canPop,
          top: 20,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (!Navigator.of(context).canPop()) ...[
                Text('Tambah Jasa Baru', style: AppTextStyles.section),
                const SizedBox(height: 4),
                Text(
                  'Lengkapi detail layanan yang ingin kamu tawarkan',
                  style: AppTextStyles.caption,
                ),
                const SizedBox(height: 20),
              ],
              AppInput(
                label: 'Nama Jasa',
                hint: 'Contoh: Desain UI/UX Aplikasi Mobile',
                controller: _nameController,
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'Wajib diisi' : null,
              ),
              const SizedBox(height: 16),
              Text(
                'Kategori',
                style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _categories.map((cat) {
                  return AppSkillTag(
                    label: cat,
                    isSelected: _category == cat,
                    onTap: () => setState(() => _category = cat),
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: AppInput(
                      label: 'Harga (Rp)',
                      hint: '500000',
                      controller: _priceController,
                      keyboardType: TextInputType.number,
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) return 'Wajib diisi';
                        if (double.tryParse(v) == null) return 'Harus angka';
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: AppInput(
                      label: 'Estimasi (Hari)',
                      hint: '3',
                      controller: _daysController,
                      keyboardType: TextInputType.number,
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) return 'Wajib diisi';
                        if (int.tryParse(v) == null) return 'Harus angka';
                        return null;
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              AppInput(
                label: 'Deskripsi Jasa',
                hint: 'Jelaskan cakupan pengerjaan dan hasil yang didapat...',
                controller: _descController,
                maxLines: 4,
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'Wajib diisi' : null,
              ),
              const SizedBox(height: 16),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: AppInput(
                      label: 'Foto / Portofolio (Opsional)',
                      hint: 'https://...',
                      controller: _photoUrlController,
                    ),
                  ),
                  const SizedBox(width: 8),
                  SizedBox(
                    height: AppSpacing.inputHeight,
                    child: AppButton(
                      label: 'Tambah',
                      variant: AppButtonVariant.secondary,
                      isFullWidth: false,
                      onPressed: _addPhoto,
                    ),
                  ),
                ],
              ),
              if (_photos.isNotEmpty) ...[
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _photos.asMap().entries.map((entry) {
                    return Chip(
                      backgroundColor: AppColors.soft,
                      side: BorderSide.none,
                      label: Text(
                        'Foto ${entry.key + 1}',
                        style: AppTextStyles.caption.copyWith(
                          color: AppColors.ink,
                        ),
                      ),
                      onDeleted: () =>
                          setState(() => _photos.removeAt(entry.key)),
                    );
                  }).toList(),
                ),
              ],
              const SizedBox(height: 24),
              AppButton(
                label: 'Simpan Jasa',
                variant: AppButtonVariant.primary,
                onPressed: _submit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
