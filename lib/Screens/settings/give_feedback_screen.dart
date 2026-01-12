import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../Design System/colors.dart';

class GiveFeedbackScreen extends StatefulWidget {
  const GiveFeedbackScreen({super.key});

  @override
  State<GiveFeedbackScreen> createState() => _GiveFeedbackScreenState();
}

class _GiveFeedbackScreenState extends State<GiveFeedbackScreen> {
  // State for the form
  int _selectedCategoryIndex = 0;
  bool _includeLogs = true;
  final TextEditingController _messageController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  // Categories matching the design
  final List<String> _categories = [
    "Suggestion",
    "Bug Report",
    "Feature Request",
    "Other",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.onyx,
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.only(
                bottom: 100,
              ), // Space for bottom button
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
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
                          "Give Feedback",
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

                  // --- HEADER TEXT ---
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 20),
                        const Text(
                          "We’d love to hear your thoughts!",
                          style: TextStyle(
                            color: AppColors.cloudWhite,
                            fontFamily: "Helvetica Neue",
                            fontSize: 26,
                            fontWeight: FontWeight.w500,
                            height: 1.1,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          "Your feedback helps us understand your needs better, so we can customize our services to you",
                          style: TextStyle(
                            color: AppColors.cloudWhite.withValues(alpha: 0.5),
                            fontFamily: "Geist",
                            fontSize: 14,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 28),

                  // --- CATEGORY SEGMENTS ---
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: List.generate(_categories.length, (index) {
                        final isSelected = _selectedCategoryIndex == index;
                        return GestureDetector(
                          onTap: () =>
                              setState(() => _selectedCategoryIndex = index),
                          child: Container(
                            margin: const EdgeInsets.only(right: 10),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColors.turkishOrange
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: isSelected
                                    ? AppColors.turkishOrange
                                    : AppColors.cloudWhite.withValues(alpha: 0.3),
                              ),
                            ),
                            child: Text(
                              _categories[index],
                              style: TextStyle(
                                color: AppColors.cloudWhite,
                                fontFamily: "Geist",
                                fontSize: 13,
                                fontWeight: isSelected
                                    ? FontWeight.w600
                                    : FontWeight.w400,
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),

                  const SizedBox(height: 28),

                  // --- MESSAGE INPUT ---
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Container(
                      height: 125,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: AppColors.cloudWhite.withValues(alpha: 0.3),
                        ),
                      ),
                      child: TextField(
                        controller: _messageController,
                        maxLines: null,
                        style: const TextStyle(
                          color: AppColors.cloudWhite,
                          fontFamily: "Geist",
                          fontSize: 14,
                        ),
                        decoration: InputDecoration(
                          hintText: "Tell us what you think...",
                          hintStyle: TextStyle(
                            color: AppColors.cloudWhite.withValues(alpha: 0.3),
                            fontFamily: "Geist",
                            fontSize: 14,
                          ),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // --- DIAGNOSTIC LOGS TOGGLE ---
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Include diagnostic logs",
                          style: TextStyle(
                            color: AppColors.cloudWhite,
                            fontFamily: "Geist",
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Transform.scale(
                          scale: 0.8,
                          child: CupertinoSwitch(
                            value: _includeLogs,
                            activeTrackColor: const Color(0xFFFF6134),
                            inactiveTrackColor: AppColors.davysGrey,
                            onChanged: (val) =>
                                setState(() => _includeLogs = val),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // --- EMAIL INPUT ---
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Container(
                      height: 50,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: AppColors.cloudWhite.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Center(
                        child: TextField(
                          controller: _emailController,
                          style: const TextStyle(
                            color: AppColors.cloudWhite,
                            fontFamily: "Geist",
                            fontSize: 14,
                          ),
                          decoration: InputDecoration(
                            hintText: "Email",
                            hintStyle: TextStyle(
                              color: AppColors.cloudWhite.withValues(alpha: 0.3),
                              fontFamily: "Geist",
                              fontSize: 14,
                            ),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.zero,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // --- SEND BUTTON (Fixed at Bottom) ---
            Positioned(
              bottom: 40,
              left: 0,
              right: 0,
              child: Center(
                child: SizedBox(
                  width: 201,
                  height: 45,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Feedback Sent! Thank you."),
                          backgroundColor: AppColors.turkishOrange,
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.turkishOrange,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      "Send Feedback",
                      style: TextStyle(
                        color: AppColors.cloudWhite,
                        fontFamily: "Geist",
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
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
