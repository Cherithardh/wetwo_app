import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../Design System/colors.dart';
import '../onboarding/screen_1.dart';

// --- IMPORTS FOR SUB-SCREENS ---
import 'personal_info_screen.dart';
import 'security_screen.dart';
import 'partner_permissions_screen.dart';
import 'manage_budgets_screen.dart';
import 'manage_categories_screen.dart';
import 'about_screen.dart';
import 'give_feedback_screen.dart';
import 'notifications_screen.dart';
import 'widgets/rate_us_dialog.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Future<void> _logout(BuildContext context) async {
    await Supabase.instance.client.auth.signOut();
    if (context.mounted) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (context) => const OnboardingScreen1()),
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.onyx, // Semantic: background
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // --- TOP BAR ---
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
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: AppColors.lightNavyBlue,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.cloudWhite.withValues(alpha: 0.2),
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
                      "Settings",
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

              // --- SECTIONS ---
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  children: [
                    // 1. Account Section
                    _buildSectionHeader("Account"),
                    _buildSettingsGroup([
                      _buildOption(
                        context,
                        icon: Icons.person_outline,
                        label: "Personal Information",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const PersonalInfoScreen(),
                            ),
                          );
                        },
                      ),
                      _buildOption(
                        context,
                        icon: Icons.shield_outlined,
                        label: "Security",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SecurityScreen(),
                            ),
                          );
                        },
                      ),
                      _buildOption(
                        context,
                        icon: Icons.supervised_user_circle_outlined,
                        label: "Partner Permissions",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const PartnerPermissionsScreen(),
                            ),
                          );
                        },
                        isLast: true,
                      ),
                    ]),

                    const SizedBox(height: 24),

                    // 2. App Preferences
                    _buildSectionHeader("App Preferences"),
                    _buildSettingsGroup([
                      _buildOption(
                        context,
                        icon: Icons.notifications_none_outlined,
                        label: "Notifications",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const NotificationScreen(),
                            ),
                          );
                        },
                      ),
                      _buildOption(
                        context,
                        icon: Icons.account_balance_wallet_outlined,
                        label: "Manage Budgets",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const ManageBudgetsScreen(),
                            ),
                          );
                        },
                      ),
                      _buildOption(
                        context,
                        icon: Icons.category_outlined,
                        label: "Manage Categories",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const ManageCategoriesScreen(),
                            ),
                          );
                        },
                        isLast: true,
                      ),
                    ]),

                    const SizedBox(height: 24),

                    // 3. Support & About
                    _buildSectionHeader("Support & About"),
                    _buildSettingsGroup([
                      _buildOption(
                        context,
                        icon: Icons.help_outline,
                        label: "Help Center",
                        onTap: () {},
                      ),
                      _buildOption(
                        context,
                        icon: Icons.mail_outline,
                        label: "Give Feedback",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const GiveFeedbackScreen(),
                            ),
                          );
                        },
                      ),
                      _buildOption(
                        context,
                        icon: Icons.star_border,
                        label: "Rate Us",
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (context) => const RateUsDialog(),
                          );
                        },
                      ),
                      _buildOption(
                        context,
                        icon: Icons.info_outline,
                        label: "About WeTwo",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const AboutScreen(),
                            ),
                          );
                        },
                        isLast: true,
                      ),
                    ]),

                    const SizedBox(height: 24),

                    // 4. Logout Button
                    GestureDetector(
                      onTap: () => _logout(context),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          vertical: 16,
                          horizontal: 20,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.darkGrey, // Semantic: surface
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Row(
                              children: [
                                Icon(
                                  Icons.logout,
                                  color: AppColors.turkishOrange,
                                  size: 24,
                                ),
                                SizedBox(width: 16),
                                Text(
                                  "Log Out",
                                  style: TextStyle(
                                    color: AppColors.turkishOrange,
                                    fontFamily: "Geist",
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                            const Icon(
                              Icons.chevron_right,
                              color: AppColors.turkishOrange,
                              size: 20,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- HELPER WIDGETS ---

  Widget _buildSectionHeader(String title) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(bottom: 10, left: 12),
      child: Text(
        title,
        style: TextStyle(
          color: AppColors.cloudWhite.withValues(alpha: 0.5),
          fontFamily: "Geist",
          fontSize: 16,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.32,
        ),
      ),
    );
  }

  Widget _buildSettingsGroup(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.darkGrey, // Semantic: surface
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.fromLTRB(20, 16, 16, 16),
      child: Column(children: children),
    );
  }

  Widget _buildOption(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool isLast = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: isLast ? 0 : 16),
        child: Column(
          children: [
            Row(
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
                const Icon(
                  Icons.chevron_right,
                  color: AppColors.turkishOrange,
                  size: 20,
                ),
              ],
            ),
            if (!isLast)
              Container(
                margin: const EdgeInsets.only(top: 12),
                height: 1,
                color: AppColors.cloudWhite.withValues(alpha: 0.1),
              ),
          ],
        ),
      ),
    );
  }
}
