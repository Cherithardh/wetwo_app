import 'package:flutter/material.dart';

class ManageBudgetsScreen extends StatefulWidget {
  const ManageBudgetsScreen({super.key});

  @override
  State<ManageBudgetsScreen> createState() => _ManageBudgetsScreenState();
}

class _ManageBudgetsScreenState extends State<ManageBudgetsScreen> {
  String _selectedCycle = "Monthly";
  bool _isBudgetAlertsOn = false;
  String _selectedImpact = "Reset Budget";

  final List<String> _cycleOptions = ["Monthly", "Weekly", "Paycheck"];
  final List<String> _impactOptions = ["Reset Budget", "Deduct from next"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: SingleChildScrollView(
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
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: const Color(0xFF30303B),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white.withOpacity(0.2),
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
                      "Manage Budgets",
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
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF202027),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      _buildDropdownRow(
                        icon: Icons.history,
                        label: "Budget Cycle",
                        value: _selectedCycle,
                        options: _cycleOptions,
                        onChanged: (val) =>
                            setState(() => _selectedCycle = val),
                      ),

                      const SizedBox(height: 16),
                      Divider(height: 1, color: Colors.white.withOpacity(0.1)),
                      const SizedBox(height: 16),

                      _buildToggleRow(
                        icon: Icons.notifications_none_outlined,
                        label: "Budget Alerts",
                        value: _isBudgetAlertsOn,
                        onChanged: (val) =>
                            setState(() => _isBudgetAlertsOn = val),
                      ),

                      const SizedBox(height: 16),
                      Divider(height: 1, color: Colors.white.withOpacity(0.1)),
                      const SizedBox(height: 16),

                      _buildDropdownRow(
                        icon: Icons.group_outlined,
                        label: "Over-Budget Impact",
                        subLabel:
                            "Manage how overspending affects your next budget cycle",
                        value: _selectedImpact,
                        options: _impactOptions,
                        onChanged: (val) =>
                            setState(() => _selectedImpact = val),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDropdownRow({
    required IconData icon,
    required String label,
    String? subLabel,
    required String value,
    required List<String> options,
    required Function(String) onChanged,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 2.0),
                child: Icon(icon, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: const TextStyle(
                        color: Colors.white,
                        fontFamily: "Geist",
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    if (subLabel != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        subLabel,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.5),
                          fontFamily: "Helvetica Neue",
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),

        GestureDetector(
          onTap: () => _showOptionsSheet(options, onChanged),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFF767680).withOpacity(0.24),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontFamily: "Helvetica Neue",
                fontSize: 12,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildToggleRow({
    required IconData icon,
    required String label,
    required bool value,
    required Function(bool) onChanged,
  }) {
    return Row(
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
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeColor: Colors.white,
          activeTrackColor: const Color(0xFFFF6134),
          inactiveThumbColor: Colors.white,
          inactiveTrackColor: Colors.grey[800],
        ),
      ],
    );
  }

  void _showOptionsSheet(List<String> options, Function(String) onSelect) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF202027),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: options.map((option) {
              return ListTile(
                title: Text(
                  option,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontFamily: "Geist",
                    fontSize: 16,
                  ),
                ),
                onTap: () {
                  onSelect(option);
                  Navigator.pop(context);
                },
              );
            }).toList(),
          ),
        );
      },
    );
  }
}
