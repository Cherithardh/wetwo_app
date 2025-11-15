import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TotalBillCard extends StatelessWidget {
  final double totalAmount;
  final int days;
  final int offset;
  const TotalBillCard({
    super.key,
    required this.totalAmount,
    required this.days,
    required this.offset,
  });

  @override
  Widget build(BuildContext context) {
    final int contentCells = offset + days;
    final int rows = (contentCells / 7).ceil();
    return Card(
      color: const Color(0xFF211F26),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Total Bill Amount",
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "Here you can see all of your bills. Now you have 23 bills for:",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              NumberFormat.currency(
                locale: 'en_IN',
                symbol: '₹',
                decimalDigits: 0,
              ).format(totalAmount),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 48,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: rows == 5 ? 65 : 45),
          ],
        ),
      ),
    );
  }
}
