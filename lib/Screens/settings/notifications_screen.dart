import 'package:flutter/cupertino.dart'; // For the iOS style switch
import 'package:flutter/material.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  // State variables for toggles
  bool _upcomingBills = false;
  bool _overdueBills = true;
  bool _largePurchases = true;
  bool _budgetUpdates = true;
  bool _goalContributions = false;
  bool _goalMilestones = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. TOP BAR
              const _TopNavBar(),

              const SizedBox(height: 24),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // --- SECTION 1: BILLS & PAYMENTS ---
                    const _SectionHeader(title: "Bills & Payments"),
                    const SizedBox(height: 10),
                    _SettingsContainer(
                      children: [
                        _SettingsTile(
                          icon: Icons.notifications_none_outlined,
                          title: "Upcoming Bill Reminders",
                          value: _upcomingBills,
                          onChanged: (v) => setState(() => _upcomingBills = v),
                          showDivider: true,
                        ),
                        _SettingsTile(
                          icon: Icons.calendar_today_outlined,
                          title: "Overdue Bill Alerts",
                          value: _overdueBills,
                          onChanged: (v) => setState(() => _overdueBills = v),
                          showDivider: false,
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // --- SECTION 2: BUDGETS & SPENDING ---
                    const _SectionHeader(title: "Budgets & Spending"),
                    const SizedBox(height: 10),
                    _SettingsContainer(
                      children: [
                        _SettingsTile(
                          icon: Icons.local_offer_outlined,
                          title: "Large Purchase Alerts",
                          value: _largePurchases,
                          onChanged: (v) => setState(() => _largePurchases = v),
                          showDivider: true,
                        ),
                        _SettingsTile(
                          icon: Icons.dashboard_customize_outlined,
                          title: "Budget Status Updates",
                          description:
                              "Alerts when you're approaching or have exceeded a category budget",
                          value: _budgetUpdates,
                          onChanged: (v) => setState(() => _budgetUpdates = v),
                          showDivider: false,
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // --- SECTION 3: GOALS & PROGRESS ---
                    const _SectionHeader(title: "Goals & Progress"),
                    const SizedBox(height: 10),
                    _SettingsContainer(
                      children: [
                        _SettingsTile(
                          icon: Icons.savings_outlined,
                          title: "Goal Contribution Reminders",
                          value: _goalContributions,
                          onChanged: (v) =>
                              setState(() => _goalContributions = v),
                          showDivider: true,
                        ),
                        _SettingsTile(
                          icon: Icons.flag_outlined,
                          title: "Goal Milestones & Completions",
                          value: _goalMilestones,
                          onChanged: (v) => setState(() => _goalMilestones = v),
                          showDivider: false,
                        ),
                      ],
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
}

// ---------------------------------------------------------------------------
// HELPER WIDGETS
// ---------------------------------------------------------------------------

class _TopNavBar extends StatelessWidget {
  const _TopNavBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Row(
        children: [
          // Back Button
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: const Color(0xFF30303B),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
              ),
              child: const Icon(
                Icons.chevron_left,
                color: Colors.white,
                size: 24,
              ),
            ),
          ),

          const SizedBox(width: 24),

          // Title
          const Text(
            "Notifications",
            style: TextStyle(
              color: Colors.white,
              fontFamily: "Helvetica Neue",
              fontSize: 22,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: Text(
        title,
        style: TextStyle(
          color: Colors.white.withValues(alpha: 0.5),
          fontFamily: "Geist",
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class _SettingsContainer extends StatelessWidget {
  final List<Widget> children;
  const _SettingsContainer({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 16, 16, 16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E20),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(children: children),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? description;
  final bool value;
  final ValueChanged<bool> onChanged;
  final bool showDivider;

  const _SettingsTile({
    required this.icon,
    required this.title,
    this.description,
    required this.value,
    required this.onChanged,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            crossAxisAlignment: description != null
                ? CrossAxisAlignment.start
                : CrossAxisAlignment.center,
            children: [
              // Icon
              Icon(icon, color: Colors.white, size: 24),

              const SizedBox(width: 16),

              // Text Area
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Text(
                        title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontFamily: "Geist",
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),

                    // Optional Description
                    if (description != null) ...[
                      Text(
                        description!,
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.5),
                          fontFamily: "Helvetica Neue",
                          fontSize: 12,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],
                  ],
                ),
              ),

              const SizedBox(width: 8),

              // Switch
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
        ),

        // Divider
        if (showDivider)
          Divider(
            color: Colors.white.withValues(alpha: 0.1),
            height: 24,
            thickness: 1,
            indent: 40,
          ),
      ],
    );
  }
}
