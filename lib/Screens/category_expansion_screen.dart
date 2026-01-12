import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'dart:ui';

class SubcategoryItem {
  final String name;
  final IconData icon;
  final double amount;
  final double percentage;

  const SubcategoryItem({
    required this.name,
    required this.icon,
    required this.amount,
    required this.percentage,
  });
}

void showCategoryExpansionOverlay({
  required BuildContext context,
  required String categoryName,
  required double totalAmount,
  required Color categoryColor,
  required List<SubcategoryItem> subcategories,
}) {
  showDialog(
    context: context,
    barrierColor: Colors.transparent,
    builder: (context) => _CategoryExpansionOverlay(
      categoryName: categoryName,
      totalAmount: totalAmount,
      categoryColor: categoryColor,
      subcategories: subcategories,
    ),
  );
}

class _CategoryExpansionOverlay extends StatelessWidget {
  final String categoryName;
  final double totalAmount;
  final Color categoryColor;
  final List<SubcategoryItem> subcategories;

  const _CategoryExpansionOverlay({
    required this.categoryName,
    required this.totalAmount,
    required this.categoryColor,
    required this.subcategories,
  });

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat.currency(
      locale: 'en_IN',
      symbol: '₹',
      decimalDigits: 0,
    );

    return GestureDetector(
      onTap: () => Navigator.pop(context),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          color: Colors.black.withValues(alpha: 0.3),
          child: Center(
            child: GestureDetector(
              onTap: () {}, // Prevent closing when tapping on content
              child: Container(
                width: 337,
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height * 0.7,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1A1E),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 8, bottom: 16),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Header section (Detail of Box)
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // Title wrapper
                              Expanded(
                                child: Text(
                                  categoryName,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 22,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: "Geist",
                                  ),
                                ),
                              ),
                              // Close button
                              GestureDetector(
                                onTap: () => Navigator.pop(context),
                                child: Container(
                                  width: 40,
                                  height: 40,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFF2A2A2E),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.close,
                                    color: Colors.white,
                                    size: 20,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                        // Amount card
                        Container(
                          width: double.infinity,
                          constraints: const BoxConstraints(minHeight: 56),
                          margin: const EdgeInsets.symmetric(horizontal: 0),
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: categoryColor,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                currencyFormat.format(totalAmount),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 24,
                                  fontWeight: FontWeight.w700,
                                  fontFamily: "Geist",
                                ),
                              ),
                              const SizedBox(height: 2),
                              const Text(
                                'Spent this Month',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: "Geist",
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        // Timeline & Category List wrapper
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: Column(
                            children: [
                              ...subcategories.asMap().entries.map((entry) {
                                final index = entry.key;
                                final item = entry.value;
                                return Column(
                                  children: [
                                    _buildSubcategoryRow(item),
                                    if (index < subcategories.length - 1)
                                      const SizedBox(height: 12),
                                  ],
                                );
                              }),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSubcategoryRow(SubcategoryItem item) {
    return Row(
      children: [
        // Icon container
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(item.icon, color: Colors.black87, size: 20),
        ),
        const SizedBox(width: 16),
        // Name
        Expanded(
          child: Text(
            item.name,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w500,
              fontFamily: "Geist",
            ),
          ),
        ),
        // Percentage
        Text(
          '${item.percentage.toInt()}%',
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.5),
            fontSize: 14,
            fontWeight: FontWeight.w500,
            fontFamily: "Geist",
          ),
        ),
        const SizedBox(width: 12),
        // Amount
        Text(
          '₹${_formatShortAmount(item.amount)}',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w600,
            fontFamily: "Geist",
          ),
        ),
      ],
    );
  }

  String _formatShortAmount(double amount) {
    if (amount >= 1000) {
      return '${(amount / 1000).toStringAsFixed(amount % 1000 == 0 ? 0 : 1)}k';
    }
    return amount.toInt().toString();
  }
}
