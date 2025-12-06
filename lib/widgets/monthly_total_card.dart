import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class MonthlyTotalCard extends StatelessWidget {
  final String title;
  final String amount;
  final bool showGraph;
  final String? graphAssetPath;
  final String? arrowAssetPath;
  final String? percent;
  final Color percentageColor;
  final bool isCenter;

  const MonthlyTotalCard({
    super.key,
    required this.title,
    required this.amount,
    this.showGraph = false,
    this.graphAssetPath,
    this.arrowAssetPath,
    this.percent,
    this.percentageColor = Colors.white,
    this.isCenter = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: isCenter
              ? CrossAxisAlignment.center
              : CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                color: Color(0xFF717171),
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 0),
            Text(
              amount,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 40,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
    
        if (showGraph)
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const SizedBox(height: 12),
              if (graphAssetPath != null)
                SizedBox(
                  width: 64,
                  height: 26,
                  child: SvgPicture.asset(
                    graphAssetPath!,
                    colorFilter: ColorFilter.mode(
                      percentageColor,
                      BlendMode.srcIn,
                    ),
                    fit: BoxFit.contain,
                  ),
                )
              else
                const SizedBox(width: 40, height: 20),
    
              const SizedBox(height: 5),
              Row(
                children: [
                  if (arrowAssetPath != null)
                    SvgPicture.asset(arrowAssetPath!, width: 16, height: 16),
                  const SizedBox(width: 7),
                  if (percent != null)
                    Text(
                      percent!,
                      style: TextStyle(
                        color: percentageColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  const SizedBox(width: 0),
                ],
              ),
            ],
          ),
      ],
    );
  }
}
