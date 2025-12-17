import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class GoalsGreetingCard extends StatelessWidget {
  const GoalsGreetingCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF7F80E4), 
        borderRadius: BorderRadius.circular(10),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -10,
            top: -10,
            child: Opacity(
              opacity: 1,
              child: SvgPicture.asset(
                'assets/star.svg',
                width: 80,
                height: 80,
                colorFilter: const ColorFilter.mode(
                  Colors.white, 
                  BlendMode.srcIn
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "You're Making It Happen",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.32,
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.7,
                  child: Text(
                    "Consistent progress across all your goals. You're building the future you want, keep it up",
                    style: TextStyle(
                      color: Color(0xB2FFFFFF),
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      height: 2
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}