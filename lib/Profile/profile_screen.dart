import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

// Design System
import 'package:wetwo_app/Design System/colors.dart';

// Constants
import 'package:wetwo_app/constants/app_icons.dart';

// Screens
import 'package:wetwo_app/Screens/settings/settings_screen.dart';
import 'package:wetwo_app/goals/one_goal_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final String? partnerName = "Priya";
  static const Color _cardColor = Color(0xFF202027);

  // Track expansion state for each section
  final Map<String, bool> _expandedSections = {
    'Gold': false,
    'Equity': false,
    'Crypto': false,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.onyx,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              children: [
                // --- TOP BAR ---
                Padding(
                  padding: const EdgeInsets.only(top: 10, bottom: 24),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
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
                                  color: AppColors.cloudWhite.withValues(
                                    alpha: 0.2,
                                  ),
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
                          const SizedBox(width: 16),
                          const Text(
                            "Profile",
                            style: TextStyle(
                              color: AppColors.cloudWhite,
                              fontFamily: "Helvetica Neue",
                              fontSize: 22,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      Container(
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
                          Icons.notifications_none,
                          color: AppColors.cloudWhite,
                          size: 24,
                        ),
                      ),
                    ],
                  ),
                ),

                // --- USER DETAILS CARD ---
                GestureDetector(
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      builder: (context) => const _AccountDetailsSheet(),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: _cardColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        const CircleAvatar(
                          radius: 25,
                          backgroundColor: AppColors.turkishOrange,
                          child: Icon(
                            Icons.person,
                            color: AppColors.cloudWhite,
                            size: 30,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Arjun",
                              style: TextStyle(
                                color: AppColors.cloudWhite,
                                fontFamily: "Geist",
                                fontSize: 20,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "+91 83287 69264",
                              style: TextStyle(
                                color: AppColors.cloudWhite.withValues(
                                  alpha: 0.5,
                                ),
                                fontFamily: "Helvetica Neue",
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // --- CONDITIONAL PARTNER SECTION ---
                if (partnerName == null) ...[
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const _InvitePartnerScreen(),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: _cardColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.supervised_user_circle_outlined,
                                color: AppColors.cloudWhite,
                                size: 22,
                              ),
                              SizedBox(width: 16),
                              Text(
                                "Invite Partner",
                                style: TextStyle(
                                  color: AppColors.cloudWhite,
                                  fontFamily: "Geist",
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          Icon(
                            Icons.chevron_right,
                            color: AppColors.turkishOrange,
                            size: 20,
                          ),
                        ],
                      ),
                    ),
                  ),
                ] else ...[
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      color: _cardColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Linked With:",
                          style: TextStyle(
                            color: AppColors.cloudWhite,
                            fontFamily: "Geist",
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Row(
                          children: [
                            Text(
                              partnerName!,
                              style: TextStyle(
                                color: AppColors.cloudWhite.withValues(
                                  alpha: 0.7,
                                ),
                                fontFamily: "Geist",
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(width: 8),
                            const CircleAvatar(
                              radius: 15,
                              backgroundColor: AppColors.lightPurple,
                              child: Icon(
                                Icons.face_3,
                                size: 18,
                                color: AppColors.cloudWhite,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],

                const SizedBox(height: 16),

                // --- STREAKS ---
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 85,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.darkGrey,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Row(
                          children: [
                            SvgPicture.asset(
                              AppIcons.fire, // Replaced: fireIcon PNG deleted
                              width: 32,
                              height: 32,
                            ),
                            const SizedBox(width: 12),
                            const Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "Budget Streak",
                                  style: TextStyle(
                                    color: Color(0xFF717171),
                                    fontSize: 10,
                                    fontFamily: "Geist",
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  "3 Months",
                                  style: TextStyle(
                                    color: AppColors.cloudWhite,
                                    fontSize: 14,
                                    fontFamily: "Geist",
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Container(
                        height: 85,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.darkGrey,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Row(
                          children: [
                            SvgPicture.asset(
                              AppIcons.piggyBank,
                              width: 32,
                              height: 32,
                            ),
                            const SizedBox(width: 12),
                            const Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "Saving Streak",
                                  style: TextStyle(
                                    color: Color(0xFF717171),
                                    fontSize: 10,
                                    fontFamily: "Geist",
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  "4 Months",
                                  style: TextStyle(
                                    color: AppColors.cloudWhite,
                                    fontSize: 14,
                                    fontFamily: "Geist",
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // --- PORTFOLIO ---
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.darkGrey,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Your Portfolio",
                        style: TextStyle(
                          color: AppColors.green,
                          fontFamily: "Geist",
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            "₹20,25,626",
                            style: TextStyle(
                              color: AppColors.cloudWhite,
                              fontFamily: "Helvetica Neue",
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(width: 8),
                          Padding(
                            padding: EdgeInsets.only(bottom: 6.0),
                            child: Text(
                              "↑ +4.8%",
                              style: TextStyle(
                                color: AppColors.green,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Total Savings",
                            style: TextStyle(
                              color: AppColors.cloudWhite,
                              fontFamily: "Geist",
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            "₹17,56,680",
                            style: TextStyle(
                              color: AppColors.cloudWhite.withValues(
                                alpha: 0.7,
                              ),
                              fontFamily: "Helvetica Neue",
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Row(
                          children: [
                            Container(
                              height: 8,
                              width: 70,
                              color: AppColors.cyan,
                            ),
                            Container(
                              height: 8,
                              width: 180,
                              color: AppColors.green,
                            ),
                            Expanded(
                              child: Container(height: 8, color: AppColors.red),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Row(
                        children: [
                          SizedBox(
                            width: 20,
                            child: Text(
                              "21%",
                              style: TextStyle(
                                color: Color(0xFF717171),
                                fontSize: 10,
                              ),
                            ),
                          ),
                          Spacer(),
                          Text(
                            "65%",
                            style: TextStyle(
                              color: Color(0xFF717171),
                              fontSize: 10,
                            ),
                          ),
                          Spacer(),
                          Text(
                            "14%",
                            style: TextStyle(
                              color: Color(0xFF717171),
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      _buildExpandableAssetSection(
                        "Gold",
                        "₹3,63,952",
                        AppColors.cyan,
                        [
                          {
                            'name': 'Sovereign Gold Bonds',
                            'value': '₹2,33,952',
                          },
                          {'name': 'Gold Coins', 'value': '₹1,33,952'},
                        ],
                      ),
                      const SizedBox(height: 12),
                      _buildExpandableAssetSection(
                        "Equity",
                        "₹12,46,780",
                        AppColors.green,
                        [
                          {
                            'name': 'Parag Parik Flexi Cap Fund',
                            'value': '₹8,33,952',
                          },
                          {'name': 'HDFC BlueChip Fund', 'value': '₹4,12,828'},
                        ],
                      ),
                      const SizedBox(height: 12),
                      _buildExpandableAssetSection(
                        "Crypto",
                        "₹2,10,102",
                        AppColors.red,
                        [
                          {'name': 'Bitcoin', 'value': '₹1,50,100'},
                          {'name': 'Solana', 'value': '₹60,002'},
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // --- OPTIONS LIST 1 ---
                Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 8,
                    horizontal: 20,
                  ),
                  decoration: BoxDecoration(
                    color: _cardColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      // Manage SIPs
                      _buildMenuOption(
                        context,
                        Icons.savings_outlined,
                        "Manage SIPs",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const _ManageSIPsScreen(),
                            ),
                          );
                        },
                      ),
                      _buildDivider(),

                      // Achieved Goals
                      _buildMenuOption(
                        context,
                        Icons.emoji_events_outlined,
                        "Achieved Goals",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const _AchievedGoalsScreen(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // --- OPTIONS LIST 2 ---
                Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 8,
                    horizontal: 20,
                  ),
                  decoration: BoxDecoration(
                    color: _cardColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      // --- SETTINGS (UPDATED NAVIGATION) ---
                      _buildMenuOption(
                        context,
                        Icons.settings_outlined,
                        "Settings",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SettingsScreen(),
                            ),
                          );
                        },
                      ),
                      _buildDivider(),
                      _buildMenuOption(
                        context,
                        Icons.logout,
                        "Log Out",
                        isDestructive: true,
                        onTap: () {},
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),
                Text(
                  "Member Since August 2025",
                  style: TextStyle(
                    color: AppColors.cloudWhite.withValues(alpha: 0.4),
                    fontFamily: "Helvetica Neue",
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- WIDGET HELPERS ---
  Widget _buildExpandableAssetSection(
    String name,
    String value,
    Color dotColor,
    List<Map<String, String>> subItems,
  ) {
    final isExpanded = _expandedSections[name] ?? false;

    return Column(
      children: [
        GestureDetector(
          onTap: () {
            setState(() {
              _expandedSections[name] = !isExpanded;
            });
          },
          child: Container(
            color: Colors.transparent,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: dotColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      name,
                      style: const TextStyle(
                        color: AppColors.cloudWhite,
                        fontSize: 14,
                        fontFamily: "Geist",
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Text(
                      value,
                      style: TextStyle(
                        color: AppColors.cloudWhite.withValues(alpha: 0.9),
                        fontSize: 14,
                        fontFamily: "Geist",
                      ),
                    ),
                    const SizedBox(width: 8),
                    AnimatedRotation(
                      turns: isExpanded ? 0.5 : 0.0,
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                      child: const Icon(
                        Icons.keyboard_arrow_down,
                        color: Color(0xFF717171),
                        size: 18,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          child: isExpanded
              ? Column(
                  children: [
                    const SizedBox(height: 12),
                    ...subItems.map(
                      (item) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _buildSubItem(item['name']!, item['value']!),
                      ),
                    ),
                  ],
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }

  Widget _buildSubItem(String name, String value) {
    return Padding(
      padding: const EdgeInsets.only(left: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            name,
            style: TextStyle(
              color: AppColors.cloudWhite.withValues(alpha: 0.7),
              fontSize: 13,
              fontFamily: "Geist",
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: AppColors.cloudWhite.withValues(alpha: 0.7),
              fontSize: 13,
              fontFamily: "Geist",
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuOption(
    BuildContext context,
    IconData icon,
    String label, {
    required VoidCallback onTap,
    bool isDestructive = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(
                  icon,
                  color: isDestructive
                      ? AppColors.turkishOrange
                      : AppColors.cloudWhite,
                  size: 22,
                ),
                const SizedBox(width: 16),
                Text(
                  label,
                  style: TextStyle(
                    color: isDestructive
                        ? AppColors.turkishOrange
                        : AppColors.cloudWhite,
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
      ),
    );
  }

  Widget _buildDivider() {
    return Container(
      height: 1,
      color: AppColors.cloudWhite.withValues(alpha: 0.1),
    );
  }
}

// ============================================================================
// MANAGE SIPs SCREEN
// ============================================================================

class _ManageSIPsScreen extends StatelessWidget {
  const _ManageSIPsScreen();

  void _showEditSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const _EditSipSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              // HEADER
              Padding(
                padding: const EdgeInsets.only(top: 10, bottom: 24),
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
                    const SizedBox(width: 20),
                    const Text(
                      "Manage SIPs",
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
              const SizedBox(height: 20),

              // SIP List
              _SipItem(
                name: "HDFC Bluechip Fund",
                amount: "₹3,000",
                onEdit: () => _showEditSheet(context),
              ),
              const SizedBox(height: 32),
              _SipItem(
                name: "ICICI Prudential Fund",
                amount: "₹3,000",
                onEdit: () => _showEditSheet(context),
              ),
              const SizedBox(height: 32),
              _SipItem(
                name: "PPFS Flexi Cap Fund",
                amount: "₹3,000",
                onEdit: () => _showEditSheet(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SipItem extends StatelessWidget {
  final String name;
  final String amount;
  final VoidCallback onEdit;

  const _SipItem({
    required this.name,
    required this.amount,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            name,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w500,
              fontFamily: "Geist",
            ),
          ),
        ),
        Text(
          amount,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.5),
            fontSize: 16,
            fontWeight: FontWeight.w500,
            fontFamily: "Geist",
          ),
        ),
        const SizedBox(width: 12),
        GestureDetector(
          onTap: onEdit,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFF2C2C2E),
              borderRadius: BorderRadius.circular(6),
            ),
            child: const Text(
              "Edit",
              style: TextStyle(
                color: Color(0xFF98989F),
                fontSize: 10,
                fontWeight: FontWeight.w500,
                fontFamily: "Geist",
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ============================================================================
// EDIT SIP SHEET (POPUP)
// ============================================================================

class _EditSipSheet extends StatefulWidget {
  const _EditSipSheet();
  @override
  State<_EditSipSheet> createState() => _EditSipSheetState();
}

class _EditSipSheetState extends State<_EditSipSheet> {
  bool _autoStepUp = false;

  void _saveChanges() {
    Navigator.pop(context); // Close sheet
    // Show Toast Overlay
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text(
          "Saving Added",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        backgroundColor: const Color(0xFF7F80E4), // Purple
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        margin: const EdgeInsets.fromLTRB(20, 0, 20, 40),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 550,
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
      decoration: const BoxDecoration(
        color: Color(0xFFF2F2F7), // White/Grey BG
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SizedBox(width: 24),
                const Text(
                  "Edit SIP",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(Icons.close, size: 24, color: Colors.black),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // Fields
          _buildField("Name:", "HDFC Bluechip Fund"),
          const SizedBox(height: 16),
          _buildField("SIP Amount:", "₹3,000"),
          const SizedBox(height: 16),

          // Saved By Row with Chip
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Saved by:",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF4A4A4A),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Row(
                    children: [
                      CircleAvatar(
                        radius: 8,
                        backgroundColor: Colors.orange,
                        child: Icon(
                          Icons.person,
                          size: 10,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(width: 6),
                      Text(
                        "Arjun",
                        style: TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // SIP Frequency Container
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "SIP Frequency",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF4A4A4A),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Text(
                            "Monthly",
                            style: TextStyle(color: Colors.white, fontSize: 10),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF4A4A4A),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Text(
                            "1st",
                            style: TextStyle(color: Colors.white, fontSize: 10),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                const Text(
                  "Next SIP on 2nd Oct 2025",
                  style: TextStyle(fontSize: 10, color: Colors.grey),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => setState(() => _autoStepUp = !_autoStepUp),
                      child: Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.black),
                          borderRadius: BorderRadius.circular(4),
                          color: _autoStepUp
                              ? Colors.black
                              : Colors.transparent,
                        ),
                        child: _autoStepUp
                            ? const Icon(
                                Icons.check,
                                size: 14,
                                color: Colors.white,
                              )
                            : null,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      "Automatic Step-Up",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const Spacer(),

          // Buttons
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 50,
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.grey),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text(
                      "Cancel",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: SizedBox(
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _saveChanges,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text(
                      "Save Changes",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildField(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          Text(
            value,
            style: const TextStyle(fontSize: 16, color: Color(0xFF8E8E93)),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// OTHER SCREENS (ACHIEVED GOALS, INVITE PARTNER, ACCOUNT DETAILS)
// (Kept as previously implemented)
// ============================================================================

class _AchievedGoalsScreen extends StatelessWidget {
  const _AchievedGoalsScreen();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 10, bottom: 24),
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
                              color: AppColors.cloudWhite.withValues(
                                alpha: 0.2,
                              ),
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
                      const SizedBox(width: 20),
                      const Text(
                        "Achieved Goals",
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
                const SizedBox(height: 10),
                const _GoalCard(
                  title: "Vacation",
                  date: "Achieved on Nov 23, 2025",
                  amount: "₹300,000",
                  isShared: true,
                ),
                const SizedBox(height: 16),
                const _GoalCard(
                  title: "Bike",
                  date: "Achieved on Nov 23, 2025",
                  amount: "₹4,50,000",
                  isShared: false,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _GoalCard extends StatelessWidget {
  final String title, date, amount;
  final bool isShared;
  const _GoalCard({
    required this.title,
    required this.date,
    required this.amount,
    this.isShared = false,
  });
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const OneGoalScreen()),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFF202027),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: const BoxDecoration(
                color: Color(0xFF646470),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.wine_bar, color: Colors.white, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          fontFamily: "Geist",
                        ),
                      ),
                      Text(
                        amount,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          fontFamily: "Geist",
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    date,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.5),
                      fontSize: 12,
                      fontFamily: "Geist",
                    ),
                  ),
                  if (isShared) ...[
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Text(
                          "Shared Goal",
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.5),
                            fontSize: 12,
                            fontFamily: "Geist",
                          ),
                        ),
                        const SizedBox(width: 8),
                        SizedBox(
                          width: 40,
                          height: 20,
                          child: Stack(
                            children: [
                              const CircleAvatar(
                                radius: 10,
                                backgroundColor: Colors.orange,
                                child: Icon(
                                  Icons.person,
                                  size: 12,
                                  color: Colors.white,
                                ),
                              ),
                              Positioned(
                                left: 14,
                                child: Container(
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: const Color(0xFF202027),
                                      width: 1.5,
                                    ),
                                  ),
                                  child: const CircleAvatar(
                                    radius: 10,
                                    backgroundColor: Colors.blue,
                                    child: Icon(
                                      Icons.person,
                                      size: 12,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InvitePartnerScreen extends StatefulWidget {
  const _InvitePartnerScreen();
  @override
  State<_InvitePartnerScreen> createState() => _InvitePartnerScreenState();
}

class _InvitePartnerScreenState extends State<_InvitePartnerScreen> {
  final PageController _pageController = PageController(viewportFraction: 0.85);
  int _currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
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
                    "Invite Partner",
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
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const TextField(
                  style: TextStyle(color: AppColors.cloudWhite),
                  decoration: InputDecoration(
                    hintText: "Search by Email",
                    hintStyle: TextStyle(color: Color(0xFF636366)),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              "OR",
              style: TextStyle(
                color: Color(0xFF636366),
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Invite via Whatsapp",
                  style: TextStyle(
                    color: AppColors.cloudWhite,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Color(0xFF25D366),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.call, color: Colors.white, size: 16),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                "Choose a card to send on WhatsApp. It's time to start your financial journey, together!",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF8E8E93),
                  fontSize: 14,
                  height: 1.4,
                ),
              ),
            ),
            const SizedBox(height: 30),
            SizedBox(
              height: 320,
              child: PageView.builder(
                controller: _pageController,
                itemCount: 3,
                onPageChanged: (index) => setState(() => _currentIndex = index),
                itemBuilder: (context, index) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE5E5EA),
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                3,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _currentIndex == index
                        ? const Color(0xFF7F80E4)
                        : const Color(0xFF3A3A3C),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AccountDetailsSheet extends StatelessWidget {
  const _AccountDetailsSheet();
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 600,
      padding: const EdgeInsets.fromLTRB(20, 32, 20, 32),
      decoration: const BoxDecoration(
        color: Color(0xFFF2F2F7),
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(
                  Icons.chevron_left,
                  size: 28,
                  color: Colors.black,
                ),
              ),
              const Text(
                "Account Details",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                  fontFamily: "Geist",
                ),
              ),
              const SizedBox(width: 28),
            ],
          ),
          const SizedBox(height: 28),
          const CircleAvatar(
            radius: 50,
            backgroundColor: Colors.white,
            child: CircleAvatar(
              radius: 46,
              backgroundColor: Color(0xFFFFE0B2),
              child: Icon(Icons.person, size: 50, color: Color(0xFF4A4A4A)),
            ),
          ),
          const SizedBox(height: 28),
          _buildDetailRow("Name", "Arjun"),
          const SizedBox(height: 16),
          _buildDetailRow("Email", "arjun@gmail.com"),
          const SizedBox(height: 16),
          _buildDetailRow("Phone Number", "+91 83287 69264"),
          const SizedBox(height: 16),
          _buildDetailRow("Date of Birth", "23rd Nov 2000"),
          const Spacer(),
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 50,
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.grey),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text(
                      "Cancel",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: SizedBox(
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text(
                      "Update Profile",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 16,
              fontWeight: FontWeight.w600,
              fontFamily: "Geist",
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Color(0xFF8E8E93),
              fontSize: 15,
              fontWeight: FontWeight.w500,
              fontFamily: "Geist",
            ),
          ),
        ],
      ),
    );
  }
}
