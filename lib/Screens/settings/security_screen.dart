import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:wetwo_app/Design System/colors.dart';

class SecurityScreen extends StatefulWidget {
  const SecurityScreen({super.key});

  @override
  State<SecurityScreen> createState() => _SecurityScreenState();
}

class _SecurityScreenState extends State<SecurityScreen> {
  // Toggle States
  bool _isAppLockOn = true;
  bool _isFaceIdOn = true;

  // Mock Data for Devices (Replace with real data later)
  final List<Map<String, String>> _devices = [
    {
      "name": "iPhone 14 Pro",
      "status": "(This Phone)",
      "os": "IOS 16.1",
      "icon": "phone",
    },
    {
      "name": "Apple Watch 6",
      "status": "",
      "os": "WatchOS 9.3.2",
      "icon": "watch",
    },
    {
      "name": "MacBook Air 2020",
      "status": "",
      "os": "MacOS Big Sur",
      "icon": "laptop",
    },
  ];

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
                      "Security",
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: "Helvetica Neue",
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(width: 40), // Spacer for balance
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  children: [
                    // --- DEVICES SECTION ---
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: const Color(0xFF202027), // Dark Grey Background
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        children: [
                          // Header
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  const Icon(
                                    Icons.devices,
                                    color: Colors.white,
                                    size: 20,
                                  ),
                                  const SizedBox(width: 10),
                                  const Text(
                                    "Devices",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontFamily: "Geist",
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                              const Icon(
                                Icons.chevron_right,
                                color: AppColors.turkishOrange,
                                size: 16,
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Divider(
                            color: Colors.white.withValues(alpha: 0.1),
                            height: 1,
                          ),
                          const SizedBox(height: 16),

                          // Device List
                          ..._devices.map((device) => _buildDeviceRow(device)),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18), // Gap
                    // --- SECURITY OPTIONS SECTION ---
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: const Color(0xFF202027), // Dark Grey Background
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        children: [
                          // 1. Turn On App Lock
                          _buildToggleRow(
                            icon: Icons.vpn_key_outlined,
                            label: "Turn On App Lock",
                            value: _isAppLockOn,
                            onChanged: (val) =>
                                setState(() => _isAppLockOn = val),
                          ),

                          _buildDivider(),

                          // 2. Change Password
                          _buildNavigationRow(
                            icon: Icons.lock_outline,
                            label: "Change Password",
                            onTap: () {
                              // TODO: Navigate to Change Password Screen
                            },
                          ),

                          _buildDivider(),

                          // 3. Face ID Authorisation
                          _buildToggleRow(
                            icon: Icons.face, // Using standard face icon
                            label: "Face ID Authorisation",
                            subLabel: "Use Face ID to unlock the app instantly",
                            value: _isFaceIdOn,
                            onChanged: (val) =>
                                setState(() => _isFaceIdOn = val),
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
      ),
    );
  }

  // --- HELPERS ---

  Widget _buildDeviceRow(Map<String, String> device) {
    IconData getIcon() {
      if (device['icon'] == 'watch') return Icons.watch;
      if (device['icon'] == 'laptop') return Icons.laptop_mac;
      return Icons.phone_iphone;
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(getIcon(), color: Colors.white54, size: 20),
              const SizedBox(width: 12),
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: device['name'],
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.6),
                        fontFamily: "Geist",
                        fontSize: 14,
                      ),
                    ),
                    if (device['status']!.isNotEmpty)
                      TextSpan(
                        text: " ${device['status']}",
                        style: const TextStyle(
                          color: AppColors
                              .turkishOrange, // Orange for current device
                          fontFamily: "Geist",
                          fontSize: 14,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
          Text(
            device['os']!,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.4),
              fontFamily: "Geist",
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToggleRow({
    required IconData icon,
    required String label,
    String? subLabel,
    required bool value,
    required Function(bool) onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            crossAxisAlignment:
                CrossAxisAlignment.start, // Align to top for multi-line
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 2.0),
                child: Icon(icon, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 16),
              Column(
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
                    SizedBox(
                      width: 200, // Limit width to wrap text
                      child: Text(
                        subLabel,
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.5),
                          fontFamily: "Helvetica Neue",
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ],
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

  Widget _buildNavigationRow({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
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
      margin: const EdgeInsets.symmetric(vertical: 12),
      height: 1,
      color: Colors.white.withValues(alpha: 0.1),
    );
  }
}
