import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../Design System/colors.dart';

class OneGoalScreen extends StatelessWidget {
  final String title;
  final String amount;
  final String savedAmount;
  final String remainingAmount;
  final double progress; // 0.0 to 1.0

  const OneGoalScreen({
    super.key,
    this.title = "Vacation",
    this.amount = "₹3,00,000",
    this.savedAmount = "1.66L",
    this.remainingAmount = "1.33L",
    this.progress = 0.55,
  });

  // --- SHEET TRIGGERS ---

  void _showAddSavingSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const _AddSavingSheet(),
    );
  }

  void _showEditGoalSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const _EditGoalSheet(),
    );
  }

  void _showManageSIPsSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const _ManageSIPsSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.onyx,
      body: Stack(
        children: [
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  // --- TOP NAVIGATION (With Dropdown Menu) ---
                  Padding(
                    padding: const EdgeInsets.only(top: 10, bottom: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                              ),
                            ),
                            child: const Icon(
                              Icons.chevron_left,
                              color: Colors.white,
                            ),
                          ),
                        ),

                        // TOP DROP DOWN MENU
                        Theme(
                          data: Theme.of(context).copyWith(
                            cardColor: const Color(
                              0xFF1C1C1E,
                            ), // Dark Background
                            popupMenuTheme: PopupMenuThemeData(
                              color: const Color(0xFF1C1C1E),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              textStyle: const TextStyle(color: Colors.white),
                            ),
                          ),
                          child: PopupMenuButton<String>(
                            offset: const Offset(0, 50),
                            icon: Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                color: AppColors.lightNavyBlue,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppColors.cloudWhite.withValues(alpha: 0.2),
                                ),
                              ),
                              child: const Icon(
                                Icons.more_vert,
                                color: Colors.white,
                              ),
                            ),
                            onSelected: (value) {
                              if (value == 'edit') _showEditGoalSheet(context);
                              if (value == 'sip') _showManageSIPsSheet(context);
                            },
                            itemBuilder: (BuildContext context) =>
                                <PopupMenuEntry<String>>[
                                  PopupMenuItem<String>(
                                    value: 'edit',
                                    child: _buildPopupItem(
                                      Icons.edit_outlined,
                                      "Edit Goal",
                                    ),
                                  ),
                                  PopupMenuItem<String>(
                                    value: 'sip',
                                    child: _buildPopupItem(
                                      Icons.savings_outlined,
                                      "Manage SIP",
                                    ),
                                  ),
                                  PopupMenuItem<String>(
                                    value: 'achieved',
                                    child: _buildPopupItem(
                                      Icons.check_circle_outline,
                                      "Mark as achieved",
                                    ),
                                  ),
                                  const PopupMenuDivider(),
                                  PopupMenuItem<String>(
                                    value: 'delete',
                                    child: _buildPopupItem(
                                      Icons.delete_outline,
                                      "Delete Goal",
                                      isDestructive: true,
                                    ),
                                  ),
                                ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 10),

                  // --- GOAL HEADER ---
                  _GoalHeader(title: title),

                  const SizedBox(height: 32),

                  // --- MAIN GOAL CARD (Chart) ---
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4,
                      vertical: 10,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Goal",
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.5),
                            fontSize: 12,
                            fontFamily: "Geist",
                          ),
                        ),
                        Text(
                          amount,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            fontFamily: "Geist",
                          ),
                        ),
                        const SizedBox(height: 24),
                        _ProgressChart(
                          progress: progress,
                          savedLabel: savedAmount,
                          remainingLabel: remainingAmount,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 32),

                  // --- SAVINGS LIST ---
                  const _SavingsList(),

                  const SizedBox(height: 100), // Spacing for FAB
                ],
              ),
            ),
          ),

          // --- FLOATING ACTION BUTTON ---
          Positioned(
            bottom: 40,
            left: 0,
            right: 0,
            child: Center(
              child: SizedBox(
                height: 50,
                width: 160,
                child: ElevatedButton.icon(
                  onPressed: () => _showAddSavingSheet(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 4,
                  ),
                  icon: const Icon(Icons.add, color: Colors.black, size: 20),
                  label: const Text(
                    "Add Savings",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      fontFamily: "Geist",
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPopupItem(
    IconData icon,
    String label, {
    bool isDestructive = false,
  }) {
    return Row(
      children: [
        Icon(
          icon,
          color: isDestructive ? AppColors.turkishOrange : Colors.white,
          size: 20,
        ),
        const SizedBox(width: 12),
        Text(
          label,
          style: TextStyle(
            color: isDestructive ? AppColors.turkishOrange : Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w500,
            fontFamily: "Geist",
          ),
        ),
      ],
    );
  }
}

// ============================================================================
// 1. ADD SAVING SHEET
// ============================================================================

class _AddSavingSheet extends StatefulWidget {
  const _AddSavingSheet();

  @override
  State<_AddSavingSheet> createState() => _AddSavingSheetState();
}

class _AddSavingSheetState extends State<_AddSavingSheet> {
  bool _isSip = false;
  bool _showAdvanced = false;

  void _handleSave() {
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text(
          "Saving Added",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w500,
            fontFamily: "Geist",
          ),
        ),
        backgroundColor: const Color(0xFF7F80E4),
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
      height: 750,
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
      decoration: const BoxDecoration(
        color: Color(0xFFF2F2F7),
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
                  "Add Saving",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                    fontFamily: "Geist",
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
          _buildInputField("Amount to Save:", "₹25,000"),
          const SizedBox(height: 16),
          _buildInputField("Investment Name:", "Parag Parik Flexi..."),
          const SizedBox(height: 16),
          _buildDropdownField("Saving Category"),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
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
                    fontFamily: "Geist",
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
                  child: Row(
                    children: const [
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
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontFamily: "Geist",
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _buildInputField("Date Saved:", "2 September 2025", isReadOnly: true),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Is this a SIP",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                    fontFamily: "Geist",
                  ),
                ),
                Transform.scale(
                  scale: 0.8,
                  child: CupertinoSwitch(
                    value: _isSip,
                    activeTrackColor: const Color(0xFFFF6134),
                    inactiveTrackColor: Colors.grey.withValues(alpha: 0.3),
                    onChanged: (val) => setState(() => _isSip = val),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          GestureDetector(
            onTap: () => setState(() => _showAdvanced = !_showAdvanced),
            child: Row(
              children: [
                Icon(
                  _showAdvanced
                      ? Icons.keyboard_arrow_down
                      : Icons.chevron_right,
                  size: 20,
                  color: Colors.black,
                ),
                const SizedBox(width: 8),
                const Text(
                  "Advanced Options",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                    fontFamily: "Geist",
                  ),
                ),
              ],
            ),
          ),
          if (_showAdvanced) ...[
            const SizedBox(height: 16),
            _buildInputField("Notes (Optional)", "Add details..."),
          ],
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
                        fontFamily: "Geist",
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
                    onPressed: _handleSave,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text(
                      "Add Saving",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        fontFamily: "Geist",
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

  Widget _buildInputField(
    String label,
    String value, {
    bool isReadOnly = false,
  }) {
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
              fontFamily: "Geist",
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              color: Color(0xFF8E8E93),
              fontFamily: "Geist",
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownField(String label) {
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
              fontFamily: "Geist",
            ),
          ),
          const SizedBox(),
        ],
      ),
    );
  }
}

// ============================================================================
// 2. EDIT GOAL SHEET
// ============================================================================

class _EditGoalSheet extends StatefulWidget {
  const _EditGoalSheet();
  @override
  State<_EditGoalSheet> createState() => _EditGoalSheetState();
}

class _EditGoalSheetState extends State<_EditGoalSheet> {
  bool _isShared = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 600,
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
      decoration: const BoxDecoration(
        color: Color(0xFFF2F2F7),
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
                  "Edit Vacation",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                    fontFamily: "Geist",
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
          _buildField("Goal Name:", "Vacation"),
          const SizedBox(height: 16),
          _buildField("Target Amount:", "₹3,00,000"),
          const SizedBox(height: 16),
          _buildField("Target Date:", "Nov 23 2025"),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Shared Goal",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                    fontFamily: "Geist",
                  ),
                ),
                Transform.scale(
                  scale: 0.8,
                  child: CupertinoSwitch(
                    value: _isShared,
                    activeTrackColor: const Color(0xFFFF6134),
                    inactiveTrackColor: Colors.grey.withValues(alpha: 0.3),
                    onChanged: (val) => setState(() => _isShared = val),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Row(
            children: [
              Icon(Icons.chevron_right, size: 20, color: Colors.black),
              SizedBox(width: 8),
              Text(
                "Advanced Options",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                  fontFamily: "Geist",
                ),
              ),
            ],
          ),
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
                        fontFamily: "Geist",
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
                      "Save Changes",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        fontFamily: "Geist",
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
              fontFamily: "Geist",
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              color: Color(0xFF8E8E93),
              fontFamily: "Geist",
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// 3. MANAGE SIPS SHEET
// ============================================================================

class _ManageSIPsSheet extends StatelessWidget {
  const _ManageSIPsSheet();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 450,
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
      decoration: const BoxDecoration(
        color: Color(0xFFF2F2F7),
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
                  "Manage SIP",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                    fontFamily: "Geist",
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
          _SipRow(
            name: "HDFC Bluechip Fund",
            amount: "₹3,000",
            onEdit: () => _openEditSip(context),
          ),
          const SizedBox(height: 16),
          _SipRow(
            name: "ICICI Prudential Fund",
            amount: "₹3,000",
            onEdit: () => _openEditSip(context),
          ),
          const SizedBox(height: 16),
          _SipRow(
            name: "PPFS Flexi Cap Fund",
            amount: "₹3,000",
            onEdit: () => _openEditSip(context),
          ),
        ],
      ),
    );
  }

  void _openEditSip(BuildContext context) {
    Navigator.pop(context);
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const _EditSipSheet(),
    );
  }
}

class _SipRow extends StatelessWidget {
  final String name, amount;
  final VoidCallback onEdit;
  const _SipRow({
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
              color: Colors.black,
              fontSize: 16,
              fontWeight: FontWeight.w600,
              fontFamily: "Geist",
            ),
          ),
        ),
        Text(
          amount,
          style: const TextStyle(
            color: Color(0xFF8E8E93),
            fontSize: 16,
            fontWeight: FontWeight.w500,
            fontFamily: "Geist",
          ),
        ),
        const SizedBox(width: 12),
        GestureDetector(
          onTap: onEdit,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFF4A4A4A),
              borderRadius: BorderRadius.circular(6),
            ),
            child: const Text(
              "Edit",
              style: TextStyle(
                color: Colors.white,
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
// 4. EDIT SIP SHEET
// ============================================================================

class _EditSipSheet extends StatefulWidget {
  const _EditSipSheet();
  @override
  State<_EditSipSheet> createState() => _EditSipSheetState();
}

class _EditSipSheetState extends State<_EditSipSheet> {
  bool _autoStepUp = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 600,
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
      decoration: const BoxDecoration(
        color: Color(0xFFF2F2F7),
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
                    fontFamily: "Geist",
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
          _buildField("Name:", "HDFC Bluechip Fund"),
          const SizedBox(height: 16),
          _buildField("SIP Amount:", "₹3,000"),
          const SizedBox(height: 16),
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
                    fontFamily: "Geist",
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
                  child: Row(
                    children: const [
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
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontFamily: "Geist",
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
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
                        fontFamily: "Geist",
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
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontFamily: "Geist",
                            ),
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
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontFamily: "Geist",
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                const Text(
                  "Next SIP on 2nd Oct 2025",
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.grey,
                    fontFamily: "Geist",
                  ),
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
                        fontFamily: "Geist",
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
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
                        fontFamily: "Geist",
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
                      "Save Changes",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        fontFamily: "Geist",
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
              fontFamily: "Geist",
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              color: Color(0xFF8E8E93),
              fontFamily: "Geist",
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// HELPER WIDGETS
// ============================================================================

class _GoalHeader extends StatelessWidget {
  final String title;
  const _GoalHeader({required this.title});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Column(
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  fontFamily: "Geist",
                ),
              ),
              Text(
                "1 month left",
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.5),
                  fontSize: 12,
                  fontFamily: "Geist",
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Joint Goal",
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.7),
                fontSize: 14,
                fontFamily: "Geist",
              ),
            ),
            const SizedBox(width: 8),
            SizedBox(
              width: 36,
              height: 20,
              child: Stack(
                children: [
                  const CircleAvatar(
                    radius: 10,
                    backgroundColor: Colors.orange,
                    child: Icon(Icons.person, size: 12, color: Colors.white),
                  ),
                  Positioned(
                    left: 12,
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.onyx, width: 2),
                      ),
                      child: const CircleAvatar(
                        radius: 10,
                        backgroundColor: Colors.blueAccent,
                        child: Icon(
                          Icons.person_3,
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
    );
  }
}

class _ProgressChart extends StatelessWidget {
  final double progress;
  final String savedLabel;
  final String remainingLabel;
  const _ProgressChart({
    required this.progress,
    required this.savedLabel,
    required this.remainingLabel,
  });
  @override
  Widget build(BuildContext context) {
    const int totalBars = 35;
    final int filledBars = (progress * totalBars).round();
    final Color barColor = const Color(0xFFD0FD3E);
    return LayoutBuilder(
      builder: (context, constraints) {
        final double barWidth =
            (constraints.maxWidth - (totalBars * 3)) / totalBars;
        return Column(
          children: [
            Row(
              children: [
                Expanded(
                  flex: (progress * 100).toInt(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        "Already Saved",
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.5),
                          fontSize: 10,
                        ),
                      ),
                      Text(
                        "₹$savedLabel",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: ((1 - progress) * 100).toInt(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Remaining",
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.5),
                          fontSize: 10,
                        ),
                      ),
                      Text(
                        "₹$remainingLabel",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 60,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: List.generate(totalBars, (index) {
                  final bool isFilled = index < filledBars;
                  if (isFilled) {
                    return Container(
                      width: barWidth,
                      height: 60,
                      decoration: BoxDecoration(
                        color: barColor,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    );
                  } else {
                    return SizedBox(
                      width: barWidth,
                      height: 30,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: List.generate(
                          4,
                          (i) => Container(
                            width: 2,
                            height: 2,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.3),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ),
                    );
                  }
                }),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _SavingsList extends StatelessWidget {
  const _SavingsList();
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Savings for This Goal",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w500,
              fontFamily: "Geist",
            ),
          ),
          const SizedBox(height: 24),
          _CategoryGroup(
            title: "Equity",
            amount: "₹12,46,780",
            dotColor: const Color(0xFF65C466),
            isExpanded: true,
            children: [
              const _FundRow(
                name: "Parag Parik Flexi Cap Fund",
                amount: "₹8,33,952",
              ),
              const _FundRow(name: "HDFC BlueChip Fund", amount: "₹4,12,828"),
            ],
          ),
          const Divider(color: Colors.white10, height: 32),
          _CategoryGroup(
            title: "Debt",
            amount: "₹3,63,952",
            dotColor: const Color(0xFF5E81AC),
            children: [
              const _FundRow(
                name: "HDFC Liquid Fund",
                amount: "₹2,33,952",
                showAvatar: true,
              ),
              const _FundRow(
                name: "ICICI Prudential Fund",
                amount: "₹1,33,952",
              ),
            ],
          ),
          const Divider(color: Colors.white10, height: 32),
          _CategoryGroup(
            title: "Gold",
            amount: "₹3,63,952",
            dotColor: AppColors.turkishOrange,
            children: [
              const _FundRow(
                name: "Sovereign Gold Bonds",
                amount: "₹2,33,952",
                showAvatar: true,
              ),
              const _FundRow(
                name: "Gold Coins",
                amount: "₹1,33,952",
                showAvatar: true,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CategoryGroup extends StatelessWidget {
  final String title;
  final String amount;
  final Color dotColor;
  final List<Widget> children;
  final bool isExpanded;
  const _CategoryGroup({
    required this.title,
    required this.amount,
    required this.dotColor,
    required this.children,
    this.isExpanded = false,
  });
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: dotColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Text(
                  amount,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.9),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  isExpanded
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                  color: Colors.white.withValues(alpha: 0.5),
                  size: 20,
                ),
              ],
            ),
          ],
        ),
        if (isExpanded) ...[
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.only(left: 22),
            child: Column(children: children),
          ),
        ],
      ],
    );
  }
}

class _FundRow extends StatelessWidget {
  final String name;
  final String amount;
  final bool showAvatar;
  const _FundRow({
    required this.name,
    required this.amount,
    this.showAvatar = false,
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Text(
                name,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.7),
                  fontSize: 14,
                ),
              ),
              if (showAvatar) ...[
                const SizedBox(width: 8),
                const CircleAvatar(
                  radius: 8,
                  backgroundColor: Colors.pinkAccent,
                  child: Icon(Icons.person_3, size: 10, color: Colors.white),
                ),
              ],
            ],
          ),
          Text(
            amount,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.7),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
