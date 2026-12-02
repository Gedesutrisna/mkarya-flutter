import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_styles.dart';
import '../utils/responsive.dart';

enum AppButtonVariant { primary, secondary, outlined, danger }

class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final Widget? icon;
  final bool isFullWidth;
  final double? height;

  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.icon,
    this.isFullWidth = true,
    this.height = AppSpacing.buttonHeight,
  });

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color fg;
    BorderSide border = BorderSide.none;

    switch (variant) {
      case AppButtonVariant.primary:
        bg = AppColors.lime;
        fg = AppColors.ink;
        break;
      case AppButtonVariant.secondary:
        bg = AppColors.soft;
        fg = AppColors.ink;
        break;
      case AppButtonVariant.outlined:
        bg = Colors.transparent;
        fg = AppColors.ink;
        border = const BorderSide(color: AppColors.ink, width: 1.2);
        break;
      case AppButtonVariant.danger:
        bg = AppColors.danger;
        fg = AppColors.white;
        break;
    }

    Widget content = Row(
      mainAxisSize: isFullWidth ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null) ...[icon!, const SizedBox(width: 8)],
        Flexible(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            softWrap: false,
            style: AppTextStyles.button.copyWith(color: fg),
          ),
        ),
      ],
    );

    return ClampedTextScale(
      child: SizedBox(
        height: height,
        width: isFullWidth ? double.infinity : null,
        child: Material(
          color: onPressed == null ? AppColors.soft : bg,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.buttonRadius),
            side: border,
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onPressed,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Center(child: content),
            ),
          ),
        ),
      ),
    );
  }
}
