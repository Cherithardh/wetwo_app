import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';

class CategoryBubbleData {
  final String title;
  final double amount;
  final Color color;
  final String iconPath;

  CategoryBubbleData({
    required this.title,
    required this.amount,
    required this.color,
    required this.iconPath,
  });
}

class SpendingChartSection extends StatelessWidget {
  final List<CategoryBubbleData> items;
  final Function(CategoryBubbleData)? onCategoryTap;

  const SpendingChartSection({
    super.key,
    required this.items,
    this.onCategoryTap,
  });

  @override
  Widget build(BuildContext context) {
    CategoryBubbleData? findData(String keyword) {
      try {
        return items.firstWhere(
          (item) => item.title.toLowerCase().contains(keyword.toLowerCase()),
        );
      } catch (e) {
        return null;
      }
    }

    final foodData = findData('Food');
    final petrolData = findData('Petrol');
    final groceriesData = findData('Groceries');
    final shoppingData = findData('Shopping');
    final essentialData = findData('Essential');

    return SizedBox(
      height: 350,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned.fill(
            top: 180,
            child: CustomPaint(painter: ChartCurvePainter()),
          ),

          if (foodData != null)
            Positioned(
              top: 40,
              right: 20,
              child: GestureDetector(
                onTap: () => onCategoryTap?.call(foodData),
                child: _buildSatelliteBubble(
                  data: foodData,
                  size: 83,
                  iconh: 24,
                  iconw: 24,
                ),
              ),
            ),
          if (petrolData != null)
            Positioned(
              top: 124,
              right: 23,
              child: GestureDetector(
                onTap: () => onCategoryTap?.call(petrolData),
                child: _buildSatelliteBubble(
                  data: petrolData,
                  size: 54,
                  iconh: 24,
                  iconw: 24,
                ),
              ),
            ),
          if (groceriesData != null)
            Positioned(
              top: 36,
              left: 60,
              child: GestureDetector(
                onTap: () => onCategoryTap?.call(groceriesData),
                child: _buildSatelliteBubble(
                  data: groceriesData,
                  size: 60,
                  iconh: 18,
                  iconw: 18,
                ),
              ),
            ),
          if (shoppingData != null)
            Positioned(
              top: 82,
              left: 3,
              child: GestureDetector(
                onTap: () => onCategoryTap?.call(shoppingData),
                child: _buildSatelliteBubble(
                  data: shoppingData,
                  size: 80,
                  iconh: 24,
                  iconw: 24,
                ),
              ),
            ),
          if (essentialData != null)
            Positioned(
              top: 60,
              child: GestureDetector(
                onTap: () => onCategoryTap?.call(essentialData),
                child: _buildCentralBubble(data: essentialData, size: 226),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildCentralBubble({
    required CategoryBubbleData data,
    required double size,
  }) {
    final currencyFormat = NumberFormat.currency(
      locale: 'en_IN',
      symbol: '₹',
      decimalDigits: 0,
    );

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: data.color),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '${data.title}:',
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            currencyFormat.format(data.amount),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 40,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSatelliteBubble({
    required CategoryBubbleData data,
    required double size,
    required double iconh,
    required double iconw,
  }) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: data.color, shape: BoxShape.circle),
      child: SvgPicture.asset(
        data.iconPath,
        colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
        height: iconh,
        width: iconw,
        fit: BoxFit.contain,
      ),
    );
  }
}

class ChartCurvePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const Gradient gradient = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Color(0x22FFFFFF), Color(0x88FFFFFF)],
    );
    final Rect colorBounds = Rect.fromLTWH(0, 0, size.width, size.height);
    final paint = Paint()
      ..shader = gradient.createShader(colorBounds)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    final path = Path();
    path.moveTo(0, size.height * 0.05);
    path.quadraticBezierTo(
      size.width * 0.5,
      size.height * 1.2,
      size.width,
      size.height * 0.05,
    );

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
