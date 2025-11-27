import 'package:flutter/material.dart';

class InsightTextCard extends StatelessWidget {
  final String text;
  const InsightTextCard({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E20),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(text, style: TextStyle(fontSize: 14, color: Color(0x80FFFFFF), fontWeight: FontWeight.w400)),
    );
  }
}
