import 'dart:math';
import 'package:flutter/material.dart';

class SpendingItem {
  final String name;
  final String amount;
  final double percentage;
  final Color color;
  final bool isHatched;

  const SpendingItem({
    required this.name,
    required this.amount,
    required this.percentage,
    required this.color,
    this.isHatched = false,
  });
}

class SpendingOverviewCard extends StatelessWidget {
  final String totalAmount;
  final List<SpendingItem> items;
  final double totalGapPercentage;
  final double chartSize;

  final double strokeWidth;
  final double innerCirclePadding;

  const SpendingOverviewCard({
    super.key,
    required this.totalAmount,
    required this.items,
    this.totalGapPercentage = 0.05,
    this.chartSize = 180,
    this.strokeWidth = 24,
    this.innerCirclePadding = 12,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.only(top: 20),
      decoration: BoxDecoration(
        color: const Color(0xFF010101),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: items
                  .map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: _buildLegendItem(item),
                    ),
                  )
                  .toList(),
            ),
          ),
          Expanded(
            flex: 5,
            child: SizedBox(
              height: chartSize,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: chartSize,
                    height: chartSize,
                    child: CustomPaint(
                      painter: _DonutSegmentsPainter(
                        items: items,
                        strokeWidth: strokeWidth,
                        totalGapPercentage: totalGapPercentage,
                        innerCirclePadding: innerCirclePadding,
                      ),
                    ),
                  ),
                  for (final overlayWidget in _buildHatchedOverlays())
                    overlayWidget,
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        totalAmount,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 2),
                      const Text(
                        "Total Expense",
                        style: TextStyle(color: Colors.grey, fontSize: 10),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLegendItem(SpendingItem item) {
    final pctString = "${(item.percentage * 100).toInt()}%";
    return Row(
      children: [
        Container(
          width: 27,
          height: 27,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: item.isHatched ? Colors.transparent : item.color,
            border: !item.isHatched ? Border.all(color: item.color) : null,
            image: item.isHatched
                ? DecorationImage(
                    image: AssetImage("assets/home-living-hatch-texture.png"),
                    fit: BoxFit.contain,
                    repeat: ImageRepeat.repeat,
                    colorFilter: ColorFilter.mode(item.color, BlendMode.srcIn),
                  )
                : null,
          ),
        ),
        const SizedBox(width: 5),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 2),
              RichText(
                text: TextSpan(
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    color: Color(0x80FFFFFF),
                  ),
                  children: [
                    TextSpan(text: item.amount),
                    TextSpan(text: " ($pctString)"),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  List<Widget> _buildHatchedOverlays() {
    final List<Widget> overlays = [];
    if (items.isEmpty) return overlays;

    final double deductionPerItem = totalGapPercentage / items.length;
    double currentRotation = 0.0;

    final double outerRadius = chartSize / 2;
    final double arcRadius = outerRadius - strokeWidth / 2;
    final double capTrimRad = (strokeWidth / 2) / arcRadius;

    for (final item in items) {
      final double originalSweep = item.percentage;
      final double visualSweep = (originalSweep - deductionPerItem).clamp(
        0.0,
        1.0,
      );

      if (item.isHatched && visualSweep > 0) {
        double startAngle = currentRotation * 2 * pi - pi / 2;
        double sweepAngle = visualSweep * 2 * pi;

        startAngle += capTrimRad;
        sweepAngle -= 2 * capTrimRad;

        if (sweepAngle > 0) {
          overlays.add(
            SizedBox(
              width: chartSize,
              height: chartSize,
              child: Center(
                child: ClipPath(
                  clipper: _ArcClipper(
                    startAngle: startAngle,
                    sweepAngle: sweepAngle,
                    strokeWidth: strokeWidth,
                  ),
                  clipBehavior: Clip.hardEdge,
                  child: Image.asset(
                    "assets/home-living-circle-hatch-texture.png",
                    width: chartSize,
                    height: chartSize,
                    fit: BoxFit.contain,
                    repeat: ImageRepeat.repeat,
                    color: item.color,
                    colorBlendMode: BlendMode.srcIn,
                  ),
                ),
              ),
            ),
          );
        }
      }

      currentRotation += originalSweep;
    }

    return overlays;
  }
}

class _DonutSegmentsPainter extends CustomPainter {
  final List<SpendingItem> items;
  final double strokeWidth;
  final double totalGapPercentage;
  final double innerCirclePadding;

  _DonutSegmentsPainter({
    required this.items,
    required this.strokeWidth,
    required this.totalGapPercentage,
    required this.innerCirclePadding,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double outerRadius = size.width / 2;
    final double arcRadius = outerRadius - strokeWidth / 2;
    final Rect rect = Rect.fromCircle(
      center: Offset(outerRadius, outerRadius),
      radius: arcRadius,
    );

    if (items.isEmpty) return;

    final double deductionPerItem = totalGapPercentage / items.length;
    double currentRotation = 0.0;

    for (final item in items) {
      final double originalSweepFraction = item.percentage;
      final double visualSweepFraction =
          (originalSweepFraction - deductionPerItem).clamp(0.0, 1.0);
      double startAngle = currentRotation * 2 * pi - pi / 2;
      double sweepAngle = visualSweepFraction * 2 * pi;

      final double capTrimRad = (strokeWidth / 2) / arcRadius;

      startAngle += capTrimRad;
      sweepAngle -= 2 * capTrimRad;
      if (sweepAngle <= 0) {
        currentRotation += originalSweepFraction;
        continue;
      }
      if (!item.isHatched) {
        final Paint paint = Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth
          ..strokeCap = StrokeCap.round
          ..color = item.color;

        canvas.drawArc(rect, startAngle, sweepAngle, false, paint);
      }
      currentRotation += originalSweepFraction;
    }

    final Paint dotPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = Color(0xFF4D4D4D);

    final double innerRadius = arcRadius - strokeWidth / 2 - innerCirclePadding;

    if (innerRadius > 2) {
      final Rect innerRect = Rect.fromCircle(
        center: Offset(outerRadius, outerRadius),
        radius: innerRadius,
      );
      const int dashes = 40;
      for (int i = 0; i < dashes; i++) {
        final double dashStart = (2 * pi / dashes) * i;
        final double dashSweep = (2 * pi / dashes) * 0.6;
        canvas.drawArc(innerRect, dashStart, dashSweep, false, dotPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class _ArcClipper extends CustomClipper<Path> {
  final double startAngle; // radians, already trimmed for capTrim
  final double sweepAngle; // radians, already trimmed for capTrim
  final double strokeWidth;

  const _ArcClipper({
    required this.startAngle,
    required this.sweepAngle,
    required this.strokeWidth,
  });

  @override
  Path getClip(Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    // arcRadius is the centerline radius where the stroke is drawn.
    final double arcRadius = (size.width / 2) - strokeWidth / 2;

    // Outer and inner radii for the annulus boundary
    final double outerR = arcRadius + strokeWidth / 2;
    final double innerR = arcRadius - strokeWidth / 2;

    final Rect outerRect = Rect.fromCircle(center: center, radius: outerR);
    final Rect innerRect = Rect.fromCircle(center: center, radius: innerR);

    // compute key points on centerline
    final double start = startAngle;
    final double end = startAngle + sweepAngle;

    final Offset outerStart = Offset(
      center.dx + outerR * cos(start),
      center.dy + outerR * sin(start),
    );
    // ignore: unused_local_variable
    final Offset outerEnd = Offset(
      center.dx + outerR * cos(end),
      center.dy + outerR * sin(end),
    );

    final Offset innerEnd = Offset(
      center.dx + innerR * cos(end),
      center.dy + innerR * sin(end),
    );
    // ignore: unused_local_variable
    final Offset innerStart = Offset(
      center.dx + innerR * cos(start),
      center.dy + innerR * sin(start),
    );

    final Path p = Path();

    // 1) Move to outer start
    p.moveTo(outerStart.dx, outerStart.dy);

    // 2) Outer arc (clockwise) — arcTo draws from current point
    p.arcTo(outerRect, start, sweepAngle, false);

    // 3) Semicircular cap at end: outerEnd -> innerEnd with radius strokeWidth/2
    // arcToPoint draws an arc from current point to the given point.
    p.arcToPoint(
      innerEnd,
      radius: Radius.circular(strokeWidth / 2),
      clockwise: true,
    );

    // 4) Inner arc back (counter-clockwise)
    p.arcTo(innerRect, end, -sweepAngle, false);

    // 5) Semicircular cap at start: innerStart -> outerStart
    p.arcToPoint(
      outerStart,
      radius: Radius.circular(strokeWidth / 2),
      clockwise: true,
    );

    p.close();
    return p;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => true;
}
