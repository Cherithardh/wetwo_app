import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:wetwo_app/constants/app_icons.dart';

class MonthSelector extends StatelessWidget {
  const MonthSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(
          AppIcons.chevronLeft,
          width: 14,
          height: 14,
          colorFilter: ColorFilter.mode(Colors.grey, BlendMode.srcIn),
        ),
        const SizedBox(width: 20),
        const Text(
          "October 2025",
          style: TextStyle(
            color: Colors.grey,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(width: 20),
        SvgPicture.asset(
          AppIcons.chevronRight,
          width: 14,
          height: 14,
          colorFilter: ColorFilter.mode(Colors.grey, BlendMode.srcIn),
        ),
      ],
    );
  }
}
