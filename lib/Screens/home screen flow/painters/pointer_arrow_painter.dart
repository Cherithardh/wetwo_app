import 'package:flutter/material.dart';

// Design System
import '../../../Design System/colors.dart';

class PointerArrowPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.cloudWhite
      ..style = PaintingStyle.fill;

    // Original SVG paper airplane pointer design
    // The SVG path points towards upper-right by default
    final path = Path();
    final w = size.width;
    final h = size.height;

    // Scale factors to fit the 11x12 viewBox into size
    final sx = w / 11;
    final sy = h / 12;

    // Original SVG path translated to Flutter Path
    path.moveTo(10.3971 * sx, 0.71368 * sy);
    path.lineTo(8.71342 * sx, 10.6744 * sy);
    path.cubicTo(
      8.62158 * sx,
      11.2177 * sy,
      7.91414 * sx,
      11.3713 * sy,
      7.60544 * sx,
      10.9149 * sy,
    );
    path.lineTo(5.04214 * sx, 7.12519 * sy);
    path.cubicTo(
      4.96811 * sx,
      7.01573 * sy,
      4.86053 * sx,
      6.9332 * sy,
      4.73562 * sx,
      6.89006 * sy,
    );
    path.lineTo(0.41131 * sx, 5.39637 * sy);
    path.cubicTo(
      -0.109492 * sx,
      5.21648 * sy,
      -0.144512 * sx,
      4.49355 * sy,
      0.35643 * sx,
      4.26408 * sy,
    );
    path.lineTo(9.54085 * sx, 0.0566787 * sy);
    path.cubicTo(
      9.98661 * sx,
      -0.147509 * sy,
      10.4789 * sx,
      0.23025 * sy,
      10.3971 * sx,
      0.71368 * sy,
    );
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
