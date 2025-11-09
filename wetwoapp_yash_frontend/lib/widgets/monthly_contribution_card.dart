import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:wetwoapp_yash_frontend/models/monthly_contri_model.dart';

class MonthlyContributionCard extends StatelessWidget {
  final MonthlyContributionModel data;
  const MonthlyContributionCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final maxAmount = data.monthData
        .map((m) => m.amount)
        .reduce((max, current) => current > max ? current : max);
    final double maxBarHeight = 100;

    return Card(
      color: const Color(0xFF1E1E20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Monthly Contribution",
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
            const SizedBox(height: 8),
            Text(
              NumberFormat.currency(
                locale: 'en_IN',
                symbol: '₹',
                decimalDigits: 0,
              ).format(data.totalContribution),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: maxBarHeight + 50,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: data.monthData.asMap().entries.map((entry) {
                  final index = entry.key;
                  final monthData = entry.value;
                  
                  final barHeight = (monthData.amount / maxAmount) * maxBarHeight;
                  final bool isCurrentMonth = index == data.monthData.length - 1;
                  final bool hasTexture = !isCurrentMonth;

                  return _buildBarColumn(
                    monthData: monthData,
                    barHeight: barHeight,
                    hasTexture: hasTexture,
                    isCurrentMonth: isCurrentMonth,
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBarColumn({
    required MonthContributionData monthData,
    required double barHeight,
    required bool hasTexture,
    required bool isCurrentMonth,
  }) {
    final barWidth = 30.0;
    final topLabel = '${(monthData.amount / 1000).toStringAsFixed(0)}k';
    final Color barColor = isCurrentMonth ? Colors.white : const Color(0xFF3A3A3C);
    
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          topLabel,
          style: const TextStyle(
            color: Colors.grey,
            fontWeight: FontWeight.bold,
            fontSize: 10,
          ),
        ),
        const SizedBox(height: 2),
        ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Stack(
            children: [
              Container(
                width: barWidth,
                height: barHeight,
                color: barColor,
              ),
              if (hasTexture)
                Container(
                  width: barWidth,
                  height: barHeight,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/hatch-texture.png'), 
                      fit: BoxFit.fitHeight,
                      repeat: ImageRepeat.repeat, 
                      opacity: 1, 
                    ),
                  ),
                ),
            ],
          ),
        ),

        const SizedBox(height: 10),
        Text(
          monthData.month,
          style: const TextStyle(
            color: Colors.grey,
            fontWeight: FontWeight.bold,
            fontSize: 10,
          ),
        ),
      ],
    );
  }
}