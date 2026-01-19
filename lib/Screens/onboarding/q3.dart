import 'package:flutter/material.dart';

// Design System
import 'package:wetwo_app/Design System/colors.dart';
import 'package:wetwo_app/Design System/typography.dart';

// Components
import 'package:wetwo_app/Components/feedback/toast_message.dart';
import 'components/option_button_onboarding.dart';
import 'components/back_button_onboarding.dart';
import 'components/bottom_bar_onboarding.dart';
import 'components/page_animation_onboarding.dart';

// Screens
import 'q4_couple.dart';
import 'q4_individual.dart';
import 'feedback_q1.dart';

class OnboardingQuestion3 extends StatefulWidget {
  final int userType;
  const OnboardingQuestion3({super.key, required this.userType});

  @override
  State<OnboardingQuestion3> createState() => _OnboardingQuestion3State();
}

class _OnboardingQuestion3State extends State<OnboardingQuestion3> {
  final Set<String> _selectedOptions = {};
  final List<String> _options = [
    "Health Insurance",
    "Term Life Insurance",
    "No high-interest debts",
    "Emergency Fund (3-6 months expenses)",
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
                              width: constraints.maxWidth * 0.6,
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
                    "Which of these do you have in place?",
                    style: AppTypography.display1.copyWith(
                      color: AppColors.cloudWhite,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "This helps us prioritize what your money should focus on first. Select all that apply:",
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

            const SizedBox(height: 36),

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

                if (widget.userType == 2) {
                  Navigator.push(
                    context,
                    PageAnimationOnboarding(
                      page: const OnboardingQuestion4Couple(),
                    ),
                  );
                } else {
                  Navigator.push(
                    context,
                    PageAnimationOnboarding(
                      page: const OnboardingQuestion4Individual(),
                    ),
                  );
                }
              },
              skipText: 'Skip Personalisation',
              onSkip: () {
                Navigator.push(
                  context,
                  PageAnimationOnboarding(
                    page: OnboardingFeedbackQuestion1(
                      userType: widget.userType,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
