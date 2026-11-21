import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../booking/data/models/booking_model.dart';
import '../../../booking/presentation/providers/booking_provider.dart';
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

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void _submit() async {
    final success = await context.read<ReviewProvider>().submitReview(
      bookingId: widget.booking.id,
      rating: _rating,
      comment: _commentController.text.trim(),
    );
    if (success && mounted) {
      await context.read<BookingProvider>().markReviewed(widget.booking.id);
      if (mounted) Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Beri Review')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.booking.serviceTitle,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Row(
              children: List.generate(5, (i) {
                return IconButton(
                  icon: Icon(
                    i < _rating ? Icons.star : Icons.star_border,
                    color: Colors.amber,
                  ),
                  onPressed: () => setState(() => _rating = i + 1),
                );
              }),
            ),
            CustomTextField(
              label: 'Komentar',
              controller: _commentController,
              maxLines: 3,
            ),
            const Spacer(),
            CustomButton(label: 'Kirim', onPressed: _submit),
          ],
        ),
      ),
    );
  }
}
