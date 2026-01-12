import 'package:flutter/material.dart';
import 'screen_question_6.dart'; // Import the next screen
import 'package:wetwo_app/Design System/colors.dart';

class OnboardingScreenQuestion5 extends StatefulWidget {
  const OnboardingScreenQuestion5({super.key});

  @override
  State<OnboardingScreenQuestion5> createState() =>
      _OnboardingScreenQuestion5State();
}

class _OnboardingScreenQuestion5State extends State<OnboardingScreenQuestion5> {
  String? _selectedOption;

  final List<String> _options = [
    "My Partner",
    "Instagram / YouTube",
    "Reddit",
    "Online article or blog",
    "Friend or Colleague",
    "Google Search / Play Store",
    "Other",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            // --- TOP BAR ---
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.only(left: 16, right: 32),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.cloudWhite.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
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

            const SizedBox(height: 40),

            // --- HEADER TEXT ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: const SizedBox(
                width: double.infinity,
                child: Text(
                  "How did you hear WeTwo?",
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: "Geist",
                    fontSize: 32,
                    fontWeight: FontWeight.w700,
                    height: 1.0,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 32),

            // --- OPTIONS LIST ---
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                itemCount: _options.length,
                separatorBuilder: (_, __) => const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  final option = _options[index];
                  final isSelected = _selectedOption == option;
                  return _buildOptionButton(option, isSelected);
                },
              ),
            ),

            // --- BOTTOM BUTTONS ---
            Container(
              width: double.infinity,
              height: 106,
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 10),
              decoration: const BoxDecoration(
                color: AppColors.onyx,
                border: Border(
                  top: BorderSide(color: AppColors.darkGrey, width: 1),
                ),
              ),
              child: Column(
                children: [
                  SizedBox(
                    width: 353,
                    height: 45,
                    child: ElevatedButton(
                      onPressed: () {
                        // UPDATED: Navigate to Question 6
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => OnboardingScreenQuestion6(),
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
                        "Continue",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          fontFamily: "Geist",
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionButton(String text, bool isSelected) {
    return GestureDetector(
      onTap: () => setState(() => _selectedOption = text),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        height: 69,
        width: 345,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFFF6134) : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected
                ? const Color(0xFFFF6134)
                : const Color(0xFF333333),
            width: 1,
          ),
        ),
        child: Center(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontFamily: "Geist",
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
