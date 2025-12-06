import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class PortfolioCard extends StatelessWidget {
  final String title;
  final String amount;
  final String percent;
  final String footerTitle;
  final String footerAmount;
  final Color accentColor;
  final String? arrowAssetPath;

  const PortfolioCard({
    super.key,
    required this.title,
    required this.amount,
    required this.percent,
    required this.footerTitle,
    required this.footerAmount,
    this.accentColor = const Color(0xFF84B035),
    this.arrowAssetPath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E20),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: accentColor,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                amount,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 40,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 12),
              Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (arrowAssetPath != null)
                      SvgPicture.asset(
                        arrowAssetPath!,
                        width: 12,
                        height: 12,
                      )
                    else
                      Icon(Icons.arrow_upward, color: accentColor, size: 12),
                    const SizedBox(width: 4),
                    Text(
                      percent,
                      style: TextStyle(
                        color: accentColor,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),   
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                footerTitle,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                footerAmount,
                style: TextStyle(
                  color: Colors.grey[500],
                  fontSize: 20,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}