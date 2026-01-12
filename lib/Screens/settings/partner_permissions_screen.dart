import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:wetwo_app/Design System/colors.dart';

class PartnerPermissionsScreen extends StatefulWidget {
  const PartnerPermissionsScreen({super.key});

  @override
  State<PartnerPermissionsScreen> createState() =>
      _PartnerPermissionsScreenState();
}

class _PartnerPermissionsScreenState extends State<PartnerPermissionsScreen> {
  // Main Toggle
  bool _isFullTransparency = true;

  // Custom Permissions Toggles
  bool _viewTransactions = false;
  bool _viewGoals = true;
  bool _viewBills = true;
  bool _viewMonthlyReport = true;
  bool _viewPortfolio = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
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
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: AppColors.lightNavyBlue, // Light Navy Blue
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.2),
                            width: 1,
                          ),
                        ),
                        child: const Icon(
                          Icons.chevron_left,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                    ),
                    const Text(
                      "Partner Permissions",
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: "Helvetica Neue",
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(width: 40),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  children: [
                    // --- LINKED WITH SECTION ---
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFF202027), // Dark Grey
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Linked With:",
                            style: TextStyle(
                              color: Colors.white,
                              fontFamily: "Geist",
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Row(
                            children: [
                              const Text(
                                "Priya",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontFamily: "Geist",
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Container(
                                width: 32,
                                height: 32,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.white24,
                                ),
                                child: const Icon(
                                  Icons.person,
                                  size: 20,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    // --- PERMISSIONS SECTION ---
                    Container(
                      // Remove internal padding here so ExpansionTile fits flush
                      decoration: BoxDecoration(
                        color: const Color(0xFF202027),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        children: [
                          // 1. Full Transparency Toggle
                          Padding(
                            padding: const EdgeInsets.all(20),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Padding(
                                      padding: EdgeInsets.only(top: 2.0),
                                      child: Icon(
                                        Icons.group_outlined,
                                        color: Colors.white,
                                        size: 24,
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        const Text(
                                          "Full Transparency",
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontFamily: "Geist",
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          "Show & view partner's dashboard",
                                          style: TextStyle(
                                            color: Colors.white.withValues(
                                              alpha: 0.5,
                                            ),
                                            fontFamily: "Helvetica Neue",
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                Transform.scale(
                                  scale: 0.8,
                                  child: CupertinoSwitch(
                                    value: _isFullTransparency,
                                    activeTrackColor: const Color(0xFFFF6134),
                                    inactiveTrackColor: Colors.white.withValues(
                                      alpha: 0.2,
                                    ),
                                    onChanged: (val) {
                                      setState(() {
                                        _isFullTransparency = val;
                                        if (val) {
                                          _viewTransactions = true;
                                          _viewGoals = true;
                                          _viewBills = true;
                                          _viewMonthlyReport = true;
                                          _viewPortfolio = true;
                                        } else {
                                          _viewTransactions = false;
                                          _viewGoals = false;
                                          _viewBills = false;
                                          _viewMonthlyReport = false;
                                          _viewPortfolio = false;
                                        }
                                      });
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const Divider(
                            height: 1,
                            color: Colors.white10,
                            indent: 20,
                            endIndent: 20,
                          ),

                          // 2. Custom Permissions Expansion Tile
                          Theme(
                            // Removes default borders of ExpansionTile
                            data: Theme.of(
                              context,
                            ).copyWith(dividerColor: Colors.transparent),
                            child: ExpansionTile(
                              tilePadding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 8,
                              ),
                              iconColor: AppColors.turkishOrange,
                              collapsedIconColor: AppColors.turkishOrange,
                              title: Row(
                                children: [
                                  const Icon(
                                    Icons.edit_outlined,
                                    color: Colors.white,
                                    size: 24,
                                  ),
                                  const SizedBox(width: 16),
                                  const Text(
                                    "Custom Permissions",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontFamily: "Geist",
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                              children: [
                                Padding(
                                  padding: const EdgeInsets.fromLTRB(
                                    20,
                                    0,
                                    20,
                                    20,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Divider(
                                        height: 1,
                                        color: Colors.white10,
                                      ),
                                      const SizedBox(height: 16),
                                      const Text(
                                        "View Your",
                                        style: TextStyle(
                                          color: Colors.white70,
                                          fontFamily: "Geist",
                                          fontSize: 14,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      _buildPermissionToggle(
                                        icon: Icons
                                            .account_balance_wallet_outlined,
                                        label: "Transactions",
                                        value: _viewTransactions,
                                        onChanged: (val) => setState(
                                          () => _viewTransactions = val,
                                        ),
                                      ),
                                      _buildPermissionToggle(
                                        icon: Icons.trending_up,
                                        label: "Goals",
                                        value: _viewGoals,
                                        onChanged: (val) =>
                                            setState(() => _viewGoals = val),
                                      ),
                                      _buildPermissionToggle(
                                        icon: Icons.receipt_long_outlined,
                                        label: "Bills",
                                        value: _viewBills,
                                        onChanged: (val) =>
                                            setState(() => _viewBills = val),
                                      ),
                                      _buildPermissionToggle(
                                        icon: Icons.bar_chart_outlined,
                                        label: "Monthly Report",
                                        value: _viewMonthlyReport,
                                        onChanged: (val) => setState(
                                          () => _viewMonthlyReport = val,
                                        ),
                                      ),
                                      _buildPermissionToggle(
                                        icon: Icons.pie_chart_outline,
                                        label: "Portfolio",
                                        value: _viewPortfolio,
                                        onChanged: (val) => setState(
                                          () => _viewPortfolio = val,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    // --- UNLINK BUTTON ---
                    GestureDetector(
                      onTap: () {
                        _showUnlinkConfirmation(context);
                      },
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          vertical: 16,
                          horizontal: 20,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF202027),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  Icons.person_remove_outlined,
                                  color: AppColors.turkishOrange,
                                  size: 24,
                                ),
                                const SizedBox(width: 16),
                                const Text(
                                  "Unlink Partner",
                                  style: TextStyle(
                                    color: AppColors
                                        .turkishOrange, // Turkish Orange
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

  Widget _buildPermissionToggle({
    required IconData icon,
    required String label,
    required bool value,
    required Function(bool) onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.white, size: 24),
              const SizedBox(width: 16),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontFamily: "Geist",
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          Transform.scale(
            scale: 0.8,
            child: CupertinoSwitch(
              value: value,
              activeTrackColor: const Color(0xFFFF6134),
              inactiveTrackColor: Colors.white.withValues(alpha: 0.2),
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }

  void _showUnlinkConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF202027),
        title: const Text(
          "Unlink Partner?",
          style: TextStyle(color: Colors.white),
        ),
        content: const Text(
          "Are you sure you want to unlink? You will lose access to shared budgets.",
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Cancel", style: TextStyle(color: Colors.white)),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text("Partner Unlinked")));
            },
            child: const Text(
              "Unlink",
              style: TextStyle(color: AppColors.turkishOrange),
            ),
          ),
        ],
      ),
    );
  }
}
