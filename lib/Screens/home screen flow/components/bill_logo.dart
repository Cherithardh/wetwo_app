import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../Design System/colors.dart';

class BillLogo extends StatelessWidget {
  final String logoPath;

  const BillLogo({super.key, required this.logoPath});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 41,
      height: 41,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: const BoxDecoration(
        color: AppColors.blueDark, // #151419
        borderRadius: BorderRadius.all(Radius.circular(100)),
      ),
      child: Center(
        child: SvgPicture.asset(
          logoPath,
          fit: BoxFit.contain,
          // colorFilter: const ColorFilter.mode(
          //   AppColors.cloudWhite,
          //   BlendMode.srcIn,
          // ),
        ),
      ),
    );
  }
}
