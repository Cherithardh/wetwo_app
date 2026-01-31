import 'dart:math';
import 'package:flutter/material.dart';

// Design System
import '../../../Design System/colors.dart';

// ---------------------------------------------------------------------------
// Arc Gauge Painter
// Custom painter for the semi-circle gauge used in Safe to Spend component
// ---------------------------------------------------------------------------
class ArcGaugePainter extends CustomPainter {
  final double percentage;
  final bool isOverSpent;
  ArcGaugePainter({required this.percentage, required this.isOverSpent});

  @override
  void paint(Canvas canvas, Size size) {
    // -------------------------------------------------------------------------
    // 1. Draw Gradient Shade (SVG Path)
    // -------------------------------------------------------------------------
    // REMOVED as per user request (too chaotic/not subtle).
    // The code block for shade path construction, clipping, and drawing is deleted.

    final center = Offset(size.width / 2, size.height);
    final radius = size.width / 2; // 63.0

    // -------------------------------------------------------------------------
    // 2. Draw Track (Full Gauge) - White 30%
    // -------------------------------------------------------------------------
    // width: 126px, height: 126px (circle), so radius = 63.
    // Our canvas is 126x63.
    const double strokeWidth = 9.0;
    const double offset = strokeWidth / 2;
    final trackPaint = Paint()
      ..color = AppColors.cloudWhite.withValues(alpha: 0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    // Draw background track (full semi-circle)
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius - offset),
      pi, //start angle
      pi, // sweep angle
      false, //dont connect to center
      trackPaint,
    );

    // -------------------------------------------------------------------------
    // 3. Draw Filled Gauge - White 100%
    // -------------------------------------------------------------------------
    final fillPaint = Paint()
      ..color = isOverSpent ? AppColors.red : AppColors.cloudWhite
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius - offset),
      pi, //start angle
      pi * percentage, // sweep angle
      false, //dont connect to center
      fillPaint,
    );
  }

  @override
  bool shouldRepaint(covariant ArcGaugePainter oldDelegate) {
    return oldDelegate.percentage != percentage;
  }
}
