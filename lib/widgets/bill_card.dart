import 'package:flutter/material.dart';

class BillCard extends StatelessWidget {
  final String icon;
  final String title;
  final String amount;
  final String frequency;
  final String status;
  final Color statusColor;
  final bool isTextAmount;

  const BillCard({
    super.key,
    required this.icon,
    required this.title,
    required this.amount,
    required this.frequency,
    required this.status,
    required this.statusColor,
    this.isTextAmount = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E20),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            child: Image.asset(icon, height: 41, width: 41),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(color: Color(0xFF717171), fontSize: 12),
          ),
          const SizedBox(height: 4),
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: const TextStyle(),
              children: [
                TextSpan(
                  text: amount,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: isTextAmount ? 16 : 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                if (!isTextAmount)
                  TextSpan(
                    text: frequency,
                    style: TextStyle(color: Colors.grey[600], fontSize: 10),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            status,
            textAlign: TextAlign.center,
            style: TextStyle(color: statusColor, fontSize: 10),
          ),
        ],
      ),
    );
  }
}
