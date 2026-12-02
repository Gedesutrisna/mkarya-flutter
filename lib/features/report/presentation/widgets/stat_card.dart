import 'package:flutter/material.dart';
import '../../../../core/widgets/app_components.dart';

class StatCard extends StatelessWidget {
  final String title;
  final String value;
  final Color? color;

  const StatCard({
    super.key,
    required this.title,
    required this.value,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTextStyles.caption,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: AppTextStyles.display.copyWith(
              color: color ?? AppColors.ink,
            ),
          ),
        ],
      ),
    );
  }
}
