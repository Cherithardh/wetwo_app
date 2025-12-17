import 'package:flutter/material.dart';
import '../../Design System/colors.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.onyx,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(
                top: 10,
                left: 16,
                right: 16,
                bottom: 20,
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.lightNavyBlue,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0x33FFFFFF),
                          width: 1,
                        ),
                      ),
                      child: const Icon(
                        Icons.chevron_left,
                        color: AppColors.cloudWhite,
                        size: 24,
                      ),
                    ),
                  ),
                  const SizedBox(width: 24),
                  const Text(
                    "About WeTwo",
                    style: TextStyle(
                      color: AppColors.cloudWhite,
                      fontFamily: "Helvetica Neue",
                      fontSize: 22,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 16,
                  horizontal: 20,
                ),
                decoration: BoxDecoration(
                  color: AppColors.darkGrey,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    _buildRow(
                      context,
                      icon: Icons.description_outlined,
                      label: "Terms & Conditions",
                    ),
                    const Divider(height: 24, color: Color(0x1AFFFFFF)),
                    _buildRow(
                      context,
                      icon: Icons.privacy_tip_outlined,
                      label: "Privacy Policy",
                    ),
                    const Divider(height: 24, color: Color(0x1AFFFFFF)),
                    _buildRow(
                      context,
                      icon: Icons.info_outline,
                      label: "WeTwo Version",
                      trailingText: "v1.1.0",
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRow(
    BuildContext context, {
    required IconData icon,
    required String label,
    String? trailingText,
  }) {
    return GestureDetector(
      onTap: trailingText == null
          ? () => ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text("$label clicked")))
          : null,
      behavior: HitTestBehavior.opaque,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, color: AppColors.cloudWhite, size: 24),
              const SizedBox(width: 16),
              Text(
                label,
                style: const TextStyle(
                  color: AppColors.cloudWhite,
                  fontFamily: "Geist",
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          if (trailingText != null)
            Text(
              trailingText,
              style: const TextStyle(
                color: AppColors.lightPurple,
                fontFamily: "Geist",
                fontSize: 14,
              ),
            )
          else
            const Icon(
              Icons.chevron_right,
              color: AppColors.turkishOrange,
              size: 20,
            ),
        ],
      ),
    );
  }
}
