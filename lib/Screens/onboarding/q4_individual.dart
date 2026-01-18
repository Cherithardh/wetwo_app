import 'package:flutter/material.dart';
import 'package:wetwo_app/Design%20System/typography.dart';
import 'feedback_q1.dart'; // Import the new Question 5 screen
import '../main_screen.dart'; // Keep this for "Skip" logic
import 'package:wetwo_app/Design System/colors.dart';
import 'components/option_button_onboarding.dart';
import 'components/back_button_onboarding.dart';
import 'components/bottom_bar_onboarding.dart';
import 'components/page_animation_onboarding.dart';
import 'package:wetwo_app/Components/feedback/toast_message.dart';

class OnboardingQuestion4Individual extends StatefulWidget {
  const OnboardingQuestion4Individual({super.key});

  @override
  State<OnboardingQuestion4Individual> createState() =>
      _OnboardingQuestion4IndividualState();
}

class _OnboardingQuestion4IndividualState
    extends State<OnboardingQuestion4Individual> {
  // Store selected items
  final Set<String> _selectedOptions = {};

  final List<String> _options = [
    "Higher Education",
    "Buy a Vehicle",
    "Save for Travelling",
    "Retirement Fund",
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
            Padding(
              padding: const EdgeInsets.only(left: 16, right: 32),
              child: Row(
                children: [
                  const OnboardingBackButton(),
                  const SizedBox(width: 24),
                  Expanded(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        return Container(
                          height: 3,
                          decoration: BoxDecoration(
                            color: AppColors.cloudWhite.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Container(
                              width: constraints.maxWidth * 0.8,
                              height: 3,
                              decoration: BoxDecoration(
                                color: AppColors.cloudWhite,
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            //Question
            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "What do you want to achieve financially?",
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

            const SizedBox(height: 40),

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

            // --- BOTTOM BUTTONS (Sticky) ---
            OnboardingBottomBar(
              onContinue: () {
                if (_selectedOptions.isEmpty) {
                  showToastMessage(
                    context,
                    'Please select at least one option',
                  );
                  return;
                }

                Navigator.push(
                  context,
                  PageAnimationOnboarding(
                    page: const OnboardingFeedbackQuestion1(userType: 1),
                  ),
                );
              },
              skipText: 'Skip Personalisation',
              onSkip: () {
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
