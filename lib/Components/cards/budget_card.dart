import 'package:flutter/material.dart';

class BudgetCard extends StatelessWidget {
  final String label;
  final Color dotColor;
  final String spentAmount;
  final String totalAmount;
  final String percentageUsed;
  final String statusText;
  final Color progressColor;
  final double progressValue;

  const BudgetCard({
    super.key,
    required this.label,
    required this.dotColor,
    required this.spentAmount,
    required this.totalAmount,
    required this.percentageUsed,
    required this.statusText,
    required this.progressColor,
    required this.progressValue,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(radius: 4, backgroundColor: dotColor),
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const Spacer(),
              RichText(
                text: TextSpan(
                  style: const TextStyle(fontSize: 16),
                  children: [
                    TextSpan(
                      text: "₹$spentAmount ",
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    TextSpan(
                      text: "of ₹$totalAmount",
                      style: TextStyle(color: Color(0x80FFFFFF)),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                percentageUsed,
                style: TextStyle(color: Color(0x80FFFFFF), fontSize: 12),
              ),
              Text(
                statusText,
                style: TextStyle(color: Color(0x80FFFFFF), fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progressValue,
              minHeight: 6,
              backgroundColor: const Color(0xFF2A2A2A),
              valueColor: AlwaysStoppedAnimation<Color>(progressColor),
            ),
          ),
        ],
      ),
    );
  }
}
