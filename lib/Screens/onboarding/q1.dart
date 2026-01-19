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
import 'q2.dart';
import 'feedback_q1.dart';

class OnboardingQuestion1 extends StatefulWidget {
  const OnboardingQuestion1({super.key});

  @override
  State<OnboardingQuestion1> createState() => _OnboardingQuestion1State();
}

class _OnboardingQuestion1State extends State<OnboardingQuestion1> {
  int _selectedOption = 0;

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
                    child: Hero(
                      tag: 'onboarding_progress',
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          return Container(
                            height: 3,
                            decoration: BoxDecoration(
                              color: AppColors.cloudWhite.withValues(
                                alpha: 0.1,
                              ),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.linear,
                                width: constraints.maxWidth * 0.2,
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
                  ),
                ],
              ),
            ),

            //Question
            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Text(
                "Are you managing finances with a partner?",
                style: AppTypography.display1.copyWith(
                  color: AppColors.cloudWhite,
                ),
              ),
            ),

            const SizedBox(height: 100),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                children: [
                  OnboardingOptionButton(
                    text: "Just me",
                    isSelected: _selectedOption == 1,
                    onTap: () => setState(
                      () => _selectedOption = _selectedOption == 1 ? 0 : 1,
                    ),
                  ),
                  const SizedBox(height: 16),
                  OnboardingOptionButton(
                    text: "Me and my partner",
                    isSelected: _selectedOption == 2,
                    onTap: () => setState(
                      () => _selectedOption = _selectedOption == 2 ? 0 : 2,
                    ),
                  ),
                ],
              ),
            ),

            const Spacer(),

            // --- BOTTOM BUTTONS (Sticky) ---
            OnboardingBottomBar(
              onContinue: () {
                if (_selectedOption != 0) {
                  Navigator.push(
                    context,
                    PageAnimationOnboarding(
                      page: OnboardingQuestion2(userType: _selectedOption),
                    ),
                  );
                } else {
                  showToastMessage(context, 'Please select an option');
                }
              },
              skipText: 'Skip Personalisation',
              onSkip: () {
                Navigator.push(
                  context,
                  PageAnimationOnboarding(
                    page: OnboardingFeedbackQuestion1(
                      userType: _selectedOption == 2 ? 2 : 1,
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
