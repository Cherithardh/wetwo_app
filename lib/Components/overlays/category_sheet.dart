import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:wetwo_app/constants/app_icons.dart';

class CategorySheetSection extends StatelessWidget {
  final Function(String categoryName, double amount, Color color)?
  onCategoryTap;
  final VoidCallback? onFilterTap;

  const CategorySheetSection({super.key, this.onCategoryTap, this.onFilterTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(32),
          topRight: Radius.circular(32),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: const [
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                    child: Text(
                      'Categories',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  Icon(Icons.keyboard_arrow_down, color: Colors.black54),
                ],
              ),
              GestureDetector(
                onTap: onFilterTap,
                child: Container(
                  width: 30,
                  height: 30,
                  padding: EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: SvgPicture.asset(AppIcons.filter),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ListView(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              _buildCategoryItem(
                'Essentials',
                45000,
                '45k',
                '46%',
                const Color(0xFFFF6134),
                AppIcons.categoryHouse,
              ),
              _buildCategoryItem(
                'Food',
                15000,
                '15k',
                '20%',
                const Color(0xFF7F80E4),
                AppIcons.categoryPizza,
              ),
              _buildCategoryItem(
                'Shopping',
                7500,
                '7.5k',
                '10%',
                const Color(0xFFF8BE00),
                AppIcons.categoryShoppingBag,
              ),
              _buildCategoryItem(
                'Groceries',
                15500,
                '15.5k',
                '21%',
                const Color(0xFF84B035),
                AppIcons.categoryWheat,
              ),
              _buildCategoryItem(
                'Petrol',
                2670,
                '2,670',
                '3%',
                const Color(0xFF7E7E7E),
                AppIcons.categoryFuel,
              ),
              const SizedBox(height: 65),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryItem(
    String title,
    double amountValue,
    String amountDisplay,
    String percentage,
    Color color,
    String icon,
  ) {
    return GestureDetector(
      onTap: () => onCategoryTap?.call(title, amountValue, color),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 16.0),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              child: SvgPicture.asset(icon, height: 24, width: 24),
            ),
            const SizedBox(width: 16),
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const Spacer(),
            Text(
              percentage,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade400,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(width: 16),
            Text(
              '₹$amountDisplay',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
