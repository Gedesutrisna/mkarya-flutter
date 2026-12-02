import 'package:flutter/material.dart';
import 'package:mkarya/core/utils/formatters.dart';
import 'package:mkarya/core/widgets/app_components.dart';
import 'package:mkarya/features/booking/presentation/screens/create_booking_screen.dart';
import 'package:mkarya/features/product/data/models/product_model.dart';

class ProductDetailScreen extends StatelessWidget {
  final ProductModel product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Jasa')),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildPortfolioBanner(),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AppSkillTag(label: product.category, isSelected: true),
                      Row(
                        children: [
                          const Icon(
                            Icons.star,
                            size: 18,
                            color: AppColors.warning,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            product.rating.toStringAsFixed(1),
                            style: AppTextStyles.body.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(product.name, style: AppTextStyles.display),
                  const SizedBox(height: 12),
                  AppCard(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          decoration: const BoxDecoration(
                            color: AppColors.soft,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.person_outline,
                            color: AppColors.ink,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product.freelancerName,
                                style: AppTextStyles.card,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Estimasi pengerjaan: ${product.estimatedDays} hari',
                                style: AppTextStyles.caption,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text('Deskripsi Layanan', style: AppTextStyles.section),
                  const SizedBox(height: 8),
                  Text(product.description, style: AppTextStyles.body),
                  const SizedBox(height: 20),
                  AppCard(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Harga Mulai Dari', style: AppTextStyles.body),
                        Text(
                          Formatters.currency(product.price),
                          style: AppTextStyles.section,
                        ),
                      ],
                    ),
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
              label: 'Booking Jasa',
              variant: AppButtonVariant.primary,
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => CreateBookingScreen(product: product),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPortfolioBanner() {
    if (product.photos.isNotEmpty) {
      return SizedBox(
        height: 180,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: product.photos.length,
          separatorBuilder: (_, _) => const SizedBox(width: 12),
          itemBuilder: (context, index) {
            return ClipRRect(
              borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
              child: Image.network(
                product.photos[index],
                width: 280,
                height: 180,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => _placeholderBox(),
              ),
            );
          },
        ),
      );
    }
    return _placeholderBox();
  }

  Widget _placeholderBox() {
    return Container(
      height: 140,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.soft,
        borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.work_outline, size: 36, color: AppColors.ink),
          const SizedBox(height: 8),
          Text('Portofolio ${product.category}', style: AppTextStyles.caption),
        ],
      ),
    );
  }
}
