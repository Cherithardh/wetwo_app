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
import 'feedback_q2_couple.dart';
import 'feedback_q2_individual.dart';

class OnboardingFeedbackQuestion1 extends StatefulWidget {
  final int userType; // 1 = Individual, 2 = Couple
  const OnboardingFeedbackQuestion1({
    super.key,
    this.userType = 1,
  }); // Default to individual if not provided

  @override
  State<OnboardingFeedbackQuestion1> createState() =>
      _OnboardingFeedbackQuestion1State();
}

class _OnboardingFeedbackQuestion1State
    extends State<OnboardingFeedbackQuestion1> {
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
              child: SizedBox(
                width: double.infinity,
                child: Text(
                  "How did you hear about WeTwo?",
                  style: AppTypography.display1.copyWith(
                    color: AppColors.cloudWhite,
                  ),
                ),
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
                  final isSelected = _selectedOption == option;
                  return OnboardingOptionButton(
                    text: option,
                    isSelected: isSelected,
                    onTap: () => setState(() {
                      if (_selectedOption == option) {
                        _selectedOption = null;
                      } else {
                        _selectedOption = option;
                      }
                    }),
                  );
                },
              ),
            ),

            // --- BOTTOM BUTTONS ---
            OnboardingBottomBar(
              onContinue: () {
                if (widget.userType == 2) {
                  Navigator.push(
                    context,
                    PageAnimationOnboarding(
                      page: const OnboardingFeedbackQuestion2Couple(),
                    ),
                  );
                } else {
                  Navigator.push(
                    context,
                    PageAnimationOnboarding(
                      page: const OnboardingFeedbackQuestion2Individual(),
                    ),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
