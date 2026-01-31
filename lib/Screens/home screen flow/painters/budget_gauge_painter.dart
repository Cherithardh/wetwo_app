import 'dart:math';
import 'package:flutter/material.dart';

// Design System
import '../../../Design System/colors.dart';

class BudgetGaugePainter extends CustomPainter {
  final double percentage;
  final bool isOverspent;

  BudgetGaugePainter({required this.percentage, this.isOverspent = false});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.6);
    final radius = size.width * 0.45;
    const strokeWidth = 14.0;

    // Clamp percentage to 100% for gauge fill (visual only)
    final clampedPercentage = percentage.clamp(0.0, 1.0);

    // Track Arc (background)
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -pi * 1.2,
      pi * 1.4,
      false,
      Paint()
        ..color = AppColors.cloudWhite.withValues(alpha: 0.1)
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeWidth = strokeWidth,
    );

    // Fill Arc (progress) - uses clamped percentage
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -pi * 1.2,
      pi * 1.4 * clampedPercentage,
      false,
      Paint()
        ..color = isOverspent ? AppColors.red : AppColors.green
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeWidth = strokeWidth,
    );
  }

  @override
  bool shouldRepaint(covariant BudgetGaugePainter oldDelegate) =>
      oldDelegate.percentage != percentage ||
      oldDelegate.isOverspent != isOverspent;
}
