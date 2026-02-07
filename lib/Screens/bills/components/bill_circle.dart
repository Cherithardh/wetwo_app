import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wetwo_app/Design System/colors.dart';
import 'package:wetwo_app/models/bill_info_model.dart';
import 'dart:math' as math;

enum BillCircleState {
  noBill,
  singleBill,
  multipleBills,
  today,
  selected,
  insult,
}

class BillCircle extends StatelessWidget {
  final int dayNumber;
  final BillCircleState state;
  final List<BillInfoModel>? bills;
  final VoidCallback? onTap;
  final bool
  isActive; // For today/selected highlight logic if separate from state

  const BillCircle({
    super.key,
    required this.dayNumber,
    required this.state,
    this.bills,
    this.onTap,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    // Circle Size
    const double size = 50.0; // Updated size per request

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
        width: size,
        height: size,
        decoration: _getDecoration(),
        alignment: Alignment.center,
        child: _buildContent(),
      ),
    );
  }

  BoxDecoration _getDecoration() {
    switch (state) {
      case BillCircleState.today:
        return const BoxDecoration(
          color: AppColors.purple,
          shape: BoxShape.circle,
        );
      case BillCircleState.selected:
        return BoxDecoration(
          color: Colors.transparent,
          shape: BoxShape.circle,
          border: Border.all(
            color: AppColors.turkishOrange,
            width: 2,
          ), // Example selected style
        );
      case BillCircleState.insult:
        return const BoxDecoration(
          color: AppColors.blueDark, // Base color
          shape: BoxShape.circle,
        );
      case BillCircleState.singleBill:
      case BillCircleState.multipleBills:
      case BillCircleState.noBill:
        // Default dark background for days with bills (multi) or empty
        // If it's a single bill, the logo fills it, but we might need a base.
        // If no bill, it might be transparent or dark depending on design.
        // Assuming dark background for unselected days generally.
        return const BoxDecoration(
          color: AppColors.blueDark, // 0xFF151419
          shape: BoxShape.circle,
        );
    }
  }

  Widget _buildContent() {
    switch (state) {
      case BillCircleState.insult:
        return Stack(
          alignment: Alignment.center,
          children: [
            // Texture overlay
            ClipOval(
              child: Image.asset(
                'assets/illustrations/texture.png',
                fit: BoxFit.cover,
                width: 50,
                height: 50,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 50,
                    height: 50,
                    color: AppColors.blueDark, // Fallback color
                  );
                },
              ),
            ),
            // Day Number
            Text(
              dayNumber.toString(),
              style: const TextStyle(
                color: Color(0xFF646470),
                fontSize: 14,
                fontWeight: FontWeight.w500,
                fontFamily: "Geist",
              ),
            ),
            // Vector dots for insult state? Request didn't specify dots on insult,
            // but user image shows texture + dots. Assuming multiple bills logic applies.
            if (bills != null && bills!.isNotEmpty)
              Align(
                alignment: Alignment.bottomCenter,
                child: _buildDots(bills!),
              ),
          ],
        );

      case BillCircleState.singleBill:
        if (bills == null || bills!.isEmpty) return _buildDayNumber();
        return ClipOval(
          child: Container(
            width: 50,
            height: 50,
            padding: const EdgeInsets.all(
              10,
            ), // Padding to ensure logo fits well
            alignment: Alignment.center,
            child: ColorFiltered(
              colorFilter: const ColorFilter.mode(Colors.grey, BlendMode.srcIn),
              child: SvgPicture.asset(
                bills!.first.iconAsset,
                fit: BoxFit.contain, // Changed from cover to contain
                width: 30, // Reduced size
                height: 30,
              ),
            ),
          ),
        );

      case BillCircleState.multipleBills:
        return Stack(
          alignment: Alignment.center,
          children: [
            // Texture overlay (added for days with dots)
            ClipOval(
              child: Image.asset(
                'assets/illustrations/texture.png',
                fit: BoxFit.cover, // Zoomed out (entire image fits/covers)
                width: 50,
                height: 50,
                color: Colors.white.withValues(
                  alpha: 0.2,
                ), // Uniform light shade
                colorBlendMode: BlendMode.srcIn,
                errorBuilder: (context, error, stackTrace) =>
                    const SizedBox.shrink(),
              ),
            ),
            Text(
              dayNumber.toString(),
              style: const TextStyle(
                color: Color(0xFF646470),
                fontSize: 14,
                fontWeight: FontWeight.w500,
                fontFamily: "Geist",
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: _buildDots(bills ?? []),
            ),
          ],
        );

      case BillCircleState.today:
        return Text(
          dayNumber.toString(),
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w600,
            fontFamily: "Geist",
          ),
        );

      case BillCircleState.selected: // Selected day content
        return Text(
          dayNumber.toString(),
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w600,
            fontFamily: "Geist",
          ),
        );

      case BillCircleState.noBill:
        return _buildDayNumber(
          color: const Color(0xFF646470),
        ); // Updated to requested grey
    }
    return const SizedBox.shrink();
  }

  Widget _buildDayNumber({Color color = Colors.white}) {
    return Text(
      dayNumber.toString(),
      style: TextStyle(
        color: color,
        fontSize: 14,
        fontWeight: FontWeight.w500,
        fontFamily: "Geist",
      ),
    );
  }

  Widget _buildDots(List<BillInfoModel> bills) {
    if (bills.isEmpty) return const SizedBox.shrink();

    // Limit to 4 dots max
    final count = math.min(bills.length, 4);

    // Filter active dots based on provided pixel values:
    // Orange: 12x12, left: 19 (Centered)
    // Green: 8x8, left: 30 (Tight)
    // Purple: 8x8, left: 12 (Tight)
    // Yellow: 6x6, left: 37 (Tight)

    final allDots = [
      // Orange
      _PixelDotDef(
        color: const Color(0xFFFF6134),
        width: 12,
        height: 12,
        left: 17,
      ),
      // Green
      _PixelDotDef(
        color: const Color(0xFF86AD34),
        width: 8,
        height: 8,
        left: 28,
      ),
      // Yellow
      _PixelDotDef(
        color: const Color(0xFFF8BE00),
        width: 6,
        height: 6,
        left: 35, // 1px overlap to close visual gap
      ),
      // Purple
      _PixelDotDef(
        color: const Color(0xFF7E7FE2),
        width: 8,
        height: 8,
        left: 10,
      ),
    ];

    // Priority order: Orange -> Green -> Yellow -> Purple
    final activeDots = allDots.sublist(0, count);

    return SizedBox(
      width: 50, // Match parent width
      height: 14, // Sufficient for offsets
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.bottomLeft,
        children: activeDots.map((dot) {
          double bottomOffset = 0;
          // Curve Logic: Orange(Center) lowest, Green/Purple(Sides) higher, Yellow(Far) highest
          if (dot.color == const Color(0xFFFF6134)) {
            // Orange
            bottomOffset = 0;
          } else if (dot.color == const Color(0xFF86AD34) ||
              dot.color == const Color(0xFF7E7FE2)) {
            // Green, Purple
            bottomOffset = 4.0;
          } else if (dot.color == const Color(0xFFF8BE00)) {
            // Yellow
            bottomOffset = 8.0;
          }

          return Positioned(
            left: dot.left,
            bottom: bottomOffset,
            child: Container(
              width: dot.width,
              height: dot.height,
              decoration: BoxDecoration(
                color: dot.color,
                shape: BoxShape.circle,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _PixelDotDef {
  final Color color;
  final double width;
  final double height;
  final double left;

  _PixelDotDef({
    required this.color,
    required this.width,
    required this.height,
    required this.left,
  });
}
