import 'dart:math' as math;
import 'package:flutter/material.dart';

enum ScreenSizeType {
  compact, // < 360 dp
  medium, // 360 .. < 600 dp
  expanded, // >= 600 dp
}

class Responsive {
  Responsive._();

  static const double compactBreakpoint = 360.0;
  static const double expandedBreakpoint = 600.0;
  static const double maxContentWidth = 600.0;

  static double width(BuildContext context) => MediaQuery.sizeOf(context).width;

  static double height(BuildContext context) =>
      MediaQuery.sizeOf(context).height;

  static double textScaleOf(BuildContext context) =>
      MediaQuery.textScalerOf(context).scale(1.0);

  static ScreenSizeType sizeType(BuildContext context) {
    final w = width(context);
    if (w < compactBreakpoint) return ScreenSizeType.compact;
    if (w < expandedBreakpoint) return ScreenSizeType.medium;
    return ScreenSizeType.expanded;
  }

  static bool isCompact(BuildContext context) =>
      width(context) < compactBreakpoint;

  static bool isExpanded(BuildContext context) =>
      width(context) >= expandedBreakpoint;

  static double horizontalPadding(BuildContext context) =>
      isCompact(context) ? 14.0 : 20.0;

  static double cardPadding(BuildContext context) =>
      isCompact(context) ? 16.0 : 20.0;

  // Hitung padding halaman agar konten terpusat di layar lebar dan aman dari floating nav
  static EdgeInsets pagePadding(
    BuildContext context, {
    bool hasFloatingNav = false,
    double top = 12.0,
  }) {
    final screenW = width(context);
    final baseHPad = horizontalPadding(context);
    final extraHPad = math.max(0.0, (screenW - maxContentWidth) / 2.0);
    final effectiveHPad = math.max(baseHPad, extraHPad);
    final bottomPad = hasFloatingNav ? 108.0 : 32.0;
    return EdgeInsets.fromLTRB(effectiveHPad, top, effectiveHPad, bottomPad);
  }
}

// Batasi skala teks pada tombol/navigasi agar layout pill tidak overflow
class ClampedTextScale extends StatelessWidget {
  final Widget child;
  final double maxScale;

  const ClampedTextScale({
    super.key,
    required this.child,
    this.maxScale = 1.25,
  });

  @override
  Widget build(BuildContext context) {
    final scaler = MediaQuery.textScalerOf(context);
    final current = scaler.scale(1.0);
    if (current <= maxScale) return child;
    return MediaQuery(
      data: MediaQuery.of(
        context,
      ).copyWith(textScaler: TextScaler.linear(maxScale)),
      child: child,
    );
  }
}
