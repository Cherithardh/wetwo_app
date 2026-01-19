import 'package:flutter/material.dart';

// Design System
import 'package:wetwo_app/Design System/colors.dart';
import 'package:wetwo_app/Design System/typography.dart';

// Components
import 'components/option_button_onboarding.dart';
import 'components/back_button_onboarding.dart';
import 'components/bottom_bar_onboarding.dart';
import 'components/page_animation_onboarding.dart';

// Screens
import '../main_screen.dart';

class OnboardingFeedbackQuestion2Couple extends StatefulWidget {
  const OnboardingFeedbackQuestion2Couple({super.key});

  @override
  State<OnboardingFeedbackQuestion2Couple> createState() =>
      _OnboardingFeedbackQuestion2CoupleState();
}

class _OnboardingFeedbackQuestion2CoupleState
    extends State<OnboardingFeedbackQuestion2Couple> {
  final Set<String> _selectedOptions = {};

  final List<String> _options = [
    "Understand where our money goes",
    "Stop money fights 😅",
    "Save better as a couple",
    "Manage money together",
    "Save on taxes",
    "Just Exploring",
  ];

  void _toggleSelection(String option) {
    setState(() {
      if (_selectedOptions.contains(option)) {
        _selectedOptions.remove(option);
      } else {
        _selectedOptions.add(option);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.onyx,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            //Top Bar
            const SizedBox(height: 6),
            const Padding(
              padding: EdgeInsets.only(left: 16, right: 32),
              child: Row(children: [OnboardingBackButton()]),
            ),

            //Question
            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "What brings you to WeTwo?",
                    style: AppTypography.display1.copyWith(
                      color: AppColors.cloudWhite,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Select all that apply:",
                    style: TextStyle(
                      color: AppColors.cloudWhite.withValues(alpha: 0.7),
                      fontSize: 12,
                      fontFamily: 'Geist',
                      fontWeight: FontWeight.w400,
                      height: 22 / 12,
                      fontFeatures: const [
                        FontFeature.disable('liga'),
                        FontFeature.disable('clig'),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            //Options
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                itemCount: _options.length,
                separatorBuilder: (_, __) => const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  final option = _options[index];
                  final isSelected = _selectedOptions.contains(option);
                  return OnboardingOptionButton(
                    text: option,
                    isSelected: isSelected,
                    onTap: () => _toggleSelection(option),
                  );
                },
              ),
            ),

            // --- BOTTOM BUTTON ---
            OnboardingBottomBar(
              onContinue: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  PageAnimationOnboarding(page: const MainScreen()),
                  (route) => false,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
