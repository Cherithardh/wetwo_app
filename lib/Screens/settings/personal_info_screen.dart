import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:wetwo_app/Design System/colors.dart';

class PersonalInfoScreen extends StatefulWidget {
  const PersonalInfoScreen({super.key});

  @override
  State<PersonalInfoScreen> createState() => _PersonalInfoScreenState();
}

class _PersonalInfoScreenState extends State<PersonalInfoScreen> {
  // Default "Static" Data
  String _name = "Arjun";
  String _email = "arjun@gmail.com";
  String _phone = "+91 83287 69264";
  String _dob = "23rd Nov 2000";

  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchUserData();
  }

  Future<void> _fetchUserData() async {
    try {
      final user = Supabase.instance.client.auth.currentUser;
      if (user != null) {
        setState(() {
          _name = user.userMetadata?['full_name'] ?? _name;
          _email = user.email ?? _email;
          _isLoading = false;
        });
      } else {
        await Future.delayed(const Duration(milliseconds: 500));
        if (mounted) setState(() => _isLoading = false);
      }
    } catch (e) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  /// Displays the "Edit Profile Picture" Overlay
  void _showEditProfileOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent, // Transparent to show custom shapes
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          decoration: const BoxDecoration(
            color: Colors.black, // Background behind the groups
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // --- HEADER ---
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(width: 24), // Spacer for centering
                  const Text(
                    "Edit profile picture",
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: "Geist",
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(
                      Icons.close,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // --- GROUP 1: Take & Choose Photo ---
              Container(
                decoration: BoxDecoration(
                  color: AppColors.darkGrey, // Dark Grey Group Background
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    // Take Photo
                    _buildOverlayOption(
                      icon: Icons.camera_alt_outlined,
                      label: "Take Photo",
                      onTap: () {
                        // TODO: Open Camera
                        Navigator.pop(context);
                      },
                    ),

                    // Divider
                    Divider(height: 1, color: Colors.white.withOpacity(0.1)),

                    // Choose Photo
                    _buildOverlayOption(
                      icon: Icons.photo_outlined, // Gallery icon
                      label: "Choose Photo",
                      onTap: () {
                        // TODO: Open Gallery
                        Navigator.pop(context);
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // --- GROUP 2: Delete Photo ---
              Container(
                decoration: BoxDecoration(
                  color: AppColors.darkGrey,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: _buildOverlayOption(
                  icon: Icons.delete_outline,
                  label: "Delete Photo",
                  textColor: AppColors.turkishOrange, // Turkish Orange/Red
                  iconColor: AppColors.turkishOrange,
                  onTap: () {
                    // TODO: Delete Logic
                    Navigator.pop(context);
                  },
                ),
              ),

              const SizedBox(height: 20), // Bottom padding
            ],
          ),
        );
      },
    );
  }

  Widget _buildOverlayOption({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    Color textColor = Colors.white,
    Color iconColor = Colors.white,
  }) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: iconColor, size: 24),
      title: Text(
        label,
        style: TextStyle(
          color: textColor,
          fontFamily: "Geist",
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: Container(width: 1), // Keeps layout balanced
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: _isLoading
            ? const Center(
                child: CircularProgressIndicator(color: Colors.white),
              )
            : SingleChildScrollView(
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
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: AppColors.lightNavyBlue,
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
                        ],
                      ),
                    ),

                    const Text(
                      "Personal Information",
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: "Helvetica Neue",
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const SizedBox(height: 32),

                    // --- PROFILE PICTURE SECTION ---
                    Column(
                      children: [
                        const Text(
                          "Profile Photo",
                          style: TextStyle(
                            color: Color(0xFF999999),
                            fontFamily: "Geist",
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 8),

                        Container(
                          width: 105,
                          height: 105,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.grey[800],
                            image: const DecorationImage(
                              image: AssetImage(
                                "assets/images/profile_avatar.png",
                              ),
                              fit: BoxFit.cover,
                            ),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.2),
                              width: 1,
                            ),
                          ),
                          child: const ClipOval(
                            child: Center(
                              child: Icon(
                                Icons.person,
                                size: 60,
                                color: Colors.white10,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 8),

                        // UPDATED: Triggers the Bottom Sheet
                        GestureDetector(
                          onTap: () => _showEditProfileOptions(context),
                          child: const Text(
                            "Edit",
                            style: TextStyle(
                              color: Colors.white,
                              fontFamily: "Geist",
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              decoration: TextDecoration
                                  .underline, // Optional underline style if desired
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 40),

                    // --- INFO FIELDS ---
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Column(
                        children: [
                          _buildInfoField("Name", _name),
                          const SizedBox(height: 20),
                          _buildInfoField("Email", _email),
                          const SizedBox(height: 20),
                          _buildInfoField("Phone Number", _phone),
                          const SizedBox(height: 20),
                          _buildInfoField("Date of Birth", _dob),
                        ],
                      ),
                    ),

                    const SizedBox(height: 60),

                    // --- ACTION BUTTONS ---
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Row(
                        children: [
                          Expanded(
                            child: SizedBox(
                              height: 46,
                              child: OutlinedButton(
                                onPressed: () => Navigator.pop(context),
                                style: OutlinedButton.styleFrom(
                                  side: BorderSide(
                                    color: Colors.white.withOpacity(0.3),
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                ),
                                child: const Text(
                                  "Cancel",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontFamily: "Geist",
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: SizedBox(
                              height: 46,
                              child: ElevatedButton(
                                onPressed: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text("Profile Updated!"),
                                    ),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  foregroundColor: Colors.black,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                  elevation: 0,
                                ),
                                child: const Text(
                                  "Update Profile",
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: "Geist",
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _buildInfoField(String label, String value) {
    return Container(
      width: double.infinity,
      height: 53,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white.withOpacity(0.3), width: 1),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontFamily: "Geist",
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: Colors.white.withOpacity(0.6),
              fontFamily: "Geist",
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
