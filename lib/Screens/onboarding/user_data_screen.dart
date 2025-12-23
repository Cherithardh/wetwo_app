import 'package:flutter/material.dart';
import 'package:wetwo_app/Design%20System/colors.dart';
import 'package:wetwo_app/Design System/typography.dart';
import 'package:wetwo_app/Components/icon_button.dart';

class UserDataScreen extends StatefulWidget {
  final String email;
  final String name;
  final String profilePicture;

  const UserDataScreen({
    super.key,
    required this.email,
    required this.name,
    required this.profilePicture,
  });
  @override
  State<UserDataScreen> createState() => _UserDataScreenState();
}

class _UserDataScreenState extends State<UserDataScreen> {
  // Controllers to manage user input for age and gender fields
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _genderController = TextEditingController();

  // Clean up controllers when screen is destroyed to prevent memory leaks
  @override
  void dispose() {
    _ageController.dispose();
    _genderController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  //Pre fill name if it exists from google sign in
  @override
  void initState() {
    super.initState();
    _nameController.text = widget.name;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16.0),
          child: AppIconButton(
            icon: Icons.chevron_left,
            onTap: () => Navigator.pop(context),
            isSmall: true,
          ),
        ),
        title: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Text(
            'Personal Information',
            style: AppTypography.heading2.copyWith(
              color: AppColors.primaryText,
            ),
          ),
        ),
      ),

      // Main content area with scrolling and 20px padding
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                // Profile Picture section (PP Box)
                Center(
                  child: Text(
                    'Profile Picture',
                    style: AppTypography.label1.copyWith(
                      color: AppColors.primaryText,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                // Circular profile picture (105px diameter)
                // Shows Google profile pic or first letter of name
                CircleAvatar(
                  radius: 52.5,
                  backgroundColor: Colors.grey,
                  backgroundImage: widget.profilePicture.isNotEmpty
                      ? NetworkImage(widget.profilePicture)
                      : null,
                  child: widget.profilePicture.isEmpty
                      ? Text(
                          widget.name.isNotEmpty
                              ? widget.name[0].toUpperCase()
                              : '?',
                          style: AppTypography.display1.copyWith(
                            color: AppColors.primaryText,
                          ),
                        )
                      : null,
                ),
                // 48px gap between profile picture and input fields
                const SizedBox(height: 48),
                // Wrapper box for all input fields
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    //Name input field
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: AppColors.cloudWhite.withValues(alpha: 0.3),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Name',
                            style: AppTypography.label1.copyWith(
                              color: AppColors.primaryText,
                            ),
                          ),
                          Flexible(
                            child: TextField(
                              controller: _nameController,
                              decoration: InputDecoration(
                                border: InputBorder.none,
                                hintText: 'Enter your name',
                                contentPadding: EdgeInsets.zero,
                                isDense: true,
                                hintStyle: AppTypography.label1.copyWith(
                                  color: AppColors.primaryText.withValues(
                                    alpha: 0.40,
                                  ),
                                ),
                              ),
                              textAlign: TextAlign.right,
                              style: AppTypography.label1.copyWith(
                                color: AppColors.primaryText.withValues(
                                  alpha: 0.40,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    //Email input field
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: AppColors.cloudWhite.withValues(alpha: 0.3),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Email',
                            style: AppTypography.label1.copyWith(
                              color: AppColors.primaryText,
                            ),
                          ),
                          Text(
                            widget.email,
                            textAlign: TextAlign.right,
                            style: AppTypography.label1.copyWith(
                              color: AppColors.primaryText.withValues(
                                alpha: 0.40,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    //Date of Birth input field
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: AppColors.cloudWhite.withValues(alpha: 0.3),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Date of Birth',
                            style: AppTypography.label1.copyWith(
                              color: AppColors.primaryText,
                            ),
                          ),
                          Text(
                            'Select date',
                            textAlign: TextAlign.right,
                            style: AppTypography.label1.copyWith(
                              color: AppColors.primaryText.withValues(
                                alpha: 0.40,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    //Gender input field
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: AppColors.cloudWhite.withValues(alpha: 0.3),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Gender',
                            style: AppTypography.label1.copyWith(
                              color: AppColors.primaryText,
                            ),
                          ),
                          Text(
                            'Select gender',
                            textAlign: TextAlign.right,
                            style: AppTypography.label1.copyWith(
                              color: AppColors.primaryText.withValues(
                                alpha: 0.40,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
