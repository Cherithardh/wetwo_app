import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class MonthSelector extends StatelessWidget {
  const MonthSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Transform.rotate(
          angle: pi,
          child: SvgPicture.asset(
            "assets/right-arrow-button.svg",
            width: 7,
            height: 14,
            colorFilter: ColorFilter.mode(Colors.grey, BlendMode.srcIn),
          ),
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
          "assets/right-arrow-button.svg",
          width: 7,
          height: 14,
          colorFilter: ColorFilter.mode(Colors.grey, BlendMode.srcIn),
        ),
      ],
    );
  }
}
