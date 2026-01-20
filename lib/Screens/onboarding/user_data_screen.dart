import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

// Design System
import 'package:wetwo_app/Design System/colors.dart';
import 'package:wetwo_app/Design System/typography.dart';

// Components
import 'package:wetwo_app/Components/buttons/icon_button.dart';
import 'package:wetwo_app/Components/overlays/option_selector.dart';
import 'package:wetwo_app/Components/buttons/bottom_action_button.dart';
import 'package:wetwo_app/Components/overlays/edit_profile_picture_overlay.dart';
import 'package:wetwo_app/Components/feedback/toast_message.dart';

// Screens
import 'package:wetwo_app/Screens/onboarding/q1.dart';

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

  DateTime? _selectedDOB; //To see if DOB is selected or not
  String? _selectedGender; // To store selected gender
  File? _profileImage; // To store captured/selected profile image
  // Clean up controllers when screen is destroyed to prevent memory leaks
  @override
  void dispose() {
    _ageController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  //Pre fill name if it exists from google sign in
  @override
  void initState() {
    super.initState();
    _nameController.text = widget.name;
    // Listen to name changes to update avatar in real-time
    _nameController.addListener(() {
      setState(() {});
    });
  }

  Future<void> _selectDate() async {
    if (Platform.isIOS) {
      // iOS: Show Cupertino wheel picker
      await _showCupertinoDatePicker();
    } else {
      // Android: Show Material calendar picker
      await _showMaterialDatePicker();
    }
  }

  // iOS-style date picker (wheel/slider)
  Future<void> _showCupertinoDatePicker() async {
    DateTime tempDate =
        _selectedDOB ?? DateTime.now().subtract(const Duration(days: 365 * 18));

    await showCupertinoModalPopup<void>(
      context: context,
      builder: (BuildContext context) {
        return Container(
          height: 300,
          padding: const EdgeInsets.only(top: 6),
          margin: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          color: CupertinoColors.systemBackground.resolveFrom(context),
          child: SafeArea(
            top: false,
            child: Column(
              children: [
                // Done button row
                Container(
                  color: CupertinoColors.systemBackground.resolveFrom(context),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CupertinoButton(
                        child: const Text(
                          'Cancel',
                          style: TextStyle(color: AppColors.turkishOrange),
                        ),
                        onPressed: () => Navigator.pop(context),
                      ),
                      CupertinoButton(
                        child: const Text(
                          'Done',
                          style: TextStyle(color: AppColors.turkishOrange),
                        ),
                        onPressed: () {
                          setState(() {
                            _selectedDOB = tempDate;
                          });
                          Navigator.pop(context);
                        },
                      ),
                    ],
                  ),
                ),
                // The date picker
                Expanded(
                  child: CupertinoDatePicker(
                    mode: CupertinoDatePickerMode.date,
                    initialDateTime: tempDate,
                    minimumDate: DateTime(1900),
                    maximumDate: DateTime.now(),
                    onDateTimeChanged: (DateTime newDate) {
                      tempDate = newDate;
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Android-style date picker (calendar) with smooth animation
  Future<void> _showMaterialDatePicker() async {
    final DateTime initialDate =
        _selectedDOB ?? DateTime.now().subtract(const Duration(days: 365 * 18));

    final DateTime? picked = await showGeneralDialog<DateTime>(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Date Picker',
      barrierColor: Colors.black54,
      transitionDuration: const Duration(milliseconds: 300),
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        // Slide up + fade animation
        return SlideTransition(
          position:
              Tween<Offset>(
                begin: const Offset(0, 0.3), // Start slightly below
                end: Offset.zero,
              ).animate(
                CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
              ),
          child: FadeTransition(opacity: animation, child: child),
        );
      },
      pageBuilder: (context, animation, secondaryAnimation) {
        return Center(
          child: DatePickerDialog(
            initialDate: initialDate,
            firstDate: DateTime(1900),
            lastDate: DateTime.now(),
          ),
        );
      },
    );

    if (picked != null) {
      setState(() {
        _selectedDOB = picked;
      });
    }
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
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 8),
                    // Circular profile picture (105px diameter)
                    // Shows Google profile pic or first letter of name
                    GestureDetector(
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          backgroundColor: Colors.transparent,
                          builder: (context) => EditProfilePictureOverlay(
                            onImageSelected: (File image) {
                              setState(() {
                                _profileImage = image;
                              });
                            },
                            onDeletePhoto: () {
                              // Check if there's a photo to delete
                              if (_profileImage != null ||
                                  widget.profilePicture.isNotEmpty) {
                                setState(() {
                                  _profileImage = null;
                                });
                                showToastMessage(
                                  context,
                                  'Profile photo deleted',
                                  type: 'normal',
                                );
                              } else {
                                showToastMessage(
                                  context,
                                  'No profile photo to delete',
                                  type: 'error',
                                );
                              }
                            },
                          ),
                        );
                      },
                      child: CircleAvatar(
                        radius: 52.5,
                        backgroundColor: Colors.grey,
                        backgroundImage: _profileImage != null
                            ? FileImage(_profileImage!)
                            : widget.profilePicture.isNotEmpty
                            ? NetworkImage(widget.profilePicture)
                            : null,
                        child:
                            _profileImage == null &&
                                widget.profilePicture.isEmpty
                            ? Text(
                                _nameController.text.isNotEmpty
                                    ? _nameController.text[0].toUpperCase()
                                    : '?',
                                style: AppTypography.display1.copyWith(
                                  color: AppColors.primaryText,
                                ),
                              )
                            : null,
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Profile Picture section (PP Box)
                    Center(
                      child: Text(
                        'Profile Picture',
                        style: AppTypography.label1.copyWith(
                          color: AppColors.primaryText,
                        ),
                      ),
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
                              color: AppColors.cloudWhite.withValues(
                                alpha: 0.3,
                              ),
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
                              const SizedBox(width: 12),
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
                              color: AppColors.cloudWhite.withValues(
                                alpha: 0.3,
                              ),
                              width: 1,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment
                                .start, // Align to top if wraps
                            children: [
                              Text(
                                'Email',
                                style: AppTypography.label1.copyWith(
                                  color: AppColors.primaryText,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  widget.email,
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

                        //Date of Birth input field
                        GestureDetector(
                          onTap: _selectDate,
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: AppColors.cloudWhite.withValues(
                                  alpha: 0.3,
                                ),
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
                                  _selectedDOB != null
                                      ? DateFormat(
                                          'd MMM yyyy',
                                        ).format(_selectedDOB!)
                                      : 'Select date',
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
                        ),

                        const SizedBox(height: 20),

                        //Gender input field
                        GestureDetector(
                          onTap: () => showOptionSelector(
                            context: context,
                            options: ['Male', 'Female', 'Other'],
                            onSelect: (val) =>
                                setState(() => _selectedGender = val),
                          ),
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: AppColors.cloudWhite.withValues(
                                  alpha: 0.3,
                                ),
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
                                  _selectedGender ?? 'Select gender',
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
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          // Bottom Button
          BottomActionButton(
            text: 'Save Profile',
            onPressed: () {
              final name = _nameController.text.trim();
              if (name.isEmpty) {
                showToastMessage(
                  context,
                  'Please enter your name',
                  type: 'error',
                );
                return;
              }
              if (_selectedDOB == null) {
                showToastMessage(
                  context,
                  'Please select your date of birth',
                  type: 'error',
                );
                return;
              }

              // Check if user is at least 18 years old
              final dob = _selectedDOB!;
              final today = DateTime.now();
              var age = today.year - dob.year;
              if (today.month < dob.month ||
                  (today.month == dob.month && today.day < dob.day)) {
                age--;
              }

              if (age < 18) {
                showToastMessage(
                  context,
                  'You must be at least 18 years old',
                  type: 'error',
                );
                return;
              }
              if (_selectedGender == null) {
                showToastMessage(
                  context,
                  'Please select your gender',
                  type: 'error',
                );
                return;
              }

              // TODO: Implement save profile logic to backend
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const OnboardingQuestion1(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
