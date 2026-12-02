import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_styles.dart';
import 'app_badge.dart';

class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;

  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.cardPadding),
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
      side: const BorderSide(color: AppColors.border, width: 1),
    );

    return Material(
      color: AppColors.white,
      shape: shape,
      clipBehavior: Clip.antiAlias,
      child: onTap != null
          ? InkWell(
              onTap: onTap,
              child: Padding(padding: padding, child: child),
            )
          : Padding(padding: padding, child: child),
    );
  }
}

class AppProjectCard extends StatelessWidget {
  final String statusLabel;
  final AppStatusType statusType;
  final String title;
  final String subtitle;
  final String dateText;
  final String statusInfo;
  final VoidCallback? onTap;

  const AppProjectCard({
    super.key,
    required this.statusLabel,
    required this.statusType,
    required this.title,
    required this.subtitle,
    required this.dateText,
    required this.statusInfo,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppStatusChip(label: statusLabel, type: statusType),
          const SizedBox(height: 10),
          Text(title, style: AppTextStyles.card),
          const SizedBox(height: 4),
          Text(subtitle, style: AppTextStyles.caption),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(
                Icons.calendar_today_outlined,
                size: 14,
                color: AppColors.muted,
              ),
              const SizedBox(width: 6),
              Text(dateText, style: AppTextStyles.caption),
            ],
          ),
          const Divider(height: 20, color: AppColors.soft),
          Text(
            statusInfo,
            style: AppTextStyles.caption.copyWith(color: AppColors.muted),
          ),
        ],
      ),
    );
  }
}

class AppFreelancerCard extends StatelessWidget {
  final String name;
  final String role;
  final bool isAvailable;
  final double rating;
  final int completedProjects;
  final List<String> skills;
  final String rateText;
  final VoidCallback? onTap;

  const AppFreelancerCard({
    super.key,
    required this.name,
    required this.role,
    this.isAvailable = true,
    required this.rating,
    required this.completedProjects,
    required this.skills,
    required this.rateText,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: AppColors.soft,
                child: Text(
                  name.isNotEmpty ? name[0] : 'U',
                  style: AppTextStyles.card.copyWith(color: AppColors.ink),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: AppTextStyles.card),
                    Text(role, style: AppTextStyles.caption),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: isAvailable ? AppColors.success : AppColors.muted,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                isAvailable ? 'Tersedia' : 'Sibuk',
                style: AppTextStyles.caption.copyWith(
                  fontWeight: FontWeight.w600,
                  color: isAvailable ? AppColors.ink : AppColors.muted,
                ),
              ),
              const SizedBox(width: 12),
              const Icon(Icons.star, size: 14, color: Colors.amber),
              const SizedBox(width: 4),
              Text(
                '$rating · $completedProjects proyek',
                style: AppTextStyles.caption,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: skills.map((s) => AppSkillTag(label: s)).toList(),
          ),
          const Divider(height: 24, color: AppColors.soft),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                rateText,
                style: AppTextStyles.body.copyWith(fontWeight: FontWeight.bold),
              ),
              Row(
                children: [
                  Text(
                    'Lihat detail',
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.ink,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 2),
                  const Icon(
                    Icons.arrow_forward,
                    size: 14,
                    color: AppColors.ink,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
