import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/widgets/app_components.dart';
import '../../../booking/data/models/booking_model.dart';
import '../../../booking/presentation/providers/booking_provider.dart';
import '../../data/models/review_model.dart';
import '../providers/review_provider.dart';

class CreateReviewScreen extends StatefulWidget {
  final BookingModel booking;

  const CreateReviewScreen({super.key, required this.booking});

  @override
  State<CreateReviewScreen> createState() => _CreateReviewScreenState();
}

class _CreateReviewScreenState extends State<CreateReviewScreen> {
  int _rating = 5;
  final _commentController = TextEditingController();
  final _photoController = TextEditingController();
  final List<String> _photos = [];

  @override
  void dispose() {
    _commentController.dispose();
    _photoController.dispose();
    super.dispose();
  }

  void _addPhoto() {
    if (_photos.length >= ReviewModel.maxPhotos) {
      AppNotification.showWarning(
        context,
        'Maksimal ${ReviewModel.maxPhotos} foto ulasan.',
      );
      return;
    }
    final url = _photoController.text.trim();
    if (url.isEmpty) return;
    setState(() {
      _photos.add(url);
      _photoController.clear();
    });
  }

  void _submit() async {
    final reviewProvider = context.read<ReviewProvider>();
    final success = await reviewProvider.submitReview(
      bookingId: widget.booking.id.toString(),
      rating: _rating,
      comment: _commentController.text.trim(),
      photos: List.of(_photos),
    );
    if (success && mounted) {
      await context.read<BookingProvider>().markReviewed(widget.booking.id);
      if (mounted) {
        AppNotification.showSuccess(context, 'Terima kasih atas ulasanmu!');
        Navigator.of(context).pop();
      }
    } else if (mounted && reviewProvider.errorMessage != null) {
      AppNotification.showError(context, reviewProvider.errorMessage!);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isSubmitting = context.watch<ReviewProvider>().isSubmitting;

    return Scaffold(
      appBar: AppBar(title: const Text('Beri Review')),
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
                        Text(
                          widget.booking.serviceTitle,
                          style: AppTextStyles.card,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Freelancer: ${widget.booking.freelancerName}',
                          style: AppTextStyles.caption,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text('Rating Layanan', style: AppTextStyles.section),
                  const SizedBox(height: 8),
                  Row(
                    children: List.generate(5, (i) {
                      return IconButton(
                        iconSize: 34,
                        icon: Icon(
                          i < _rating ? Icons.star : Icons.star_border,
                          color: AppColors.warning,
                        ),
                        onPressed: () => setState(() => _rating = i + 1),
                      );
                    }),
                  ),
                  const SizedBox(height: 16),
                  AppInput(
                    label: 'Komentar Ulasan',
                    hint: 'Bagikan pengalamanmu bekerja sama...',
                    controller: _commentController,
                    maxLines: 4,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: AppInput(
                          label:
                              'Lampiran Foto (${_photos.length}/${ReviewModel.maxPhotos})',
                          hint: 'URL foto hasil kerja (opsional)',
                          controller: _photoController,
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
              label: isSubmitting ? 'Mengirim...' : 'Kirim Review',
              variant: AppButtonVariant.primary,
              onPressed: isSubmitting ? null : _submit,
            ),
          ),
        ],
      ),
    );
  }
}
