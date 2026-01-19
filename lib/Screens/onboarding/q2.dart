import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// Design System
import 'package:wetwo_app/Design System/colors.dart';
import 'package:wetwo_app/Design System/typography.dart';

// Components
import 'package:wetwo_app/Components/feedback/toast_message.dart';
import 'components/back_button_onboarding.dart';
import 'components/bottom_bar_onboarding.dart';
import 'components/page_animation_onboarding.dart';

// Screens
import 'q3.dart';
import 'feedback_q1.dart';

class OnboardingQuestion2 extends StatefulWidget {
  final int userType;
  const OnboardingQuestion2({super.key, required this.userType});

  @override
  State<OnboardingQuestion2> createState() => _OnboardingQuestion2State();
}

class _OnboardingQuestion2State extends State<OnboardingQuestion2> {
  final TextEditingController _incomeController = TextEditingController();

  @override
  void dispose() {
    _incomeController.dispose();
    super.dispose();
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
                                width: constraints.maxWidth * 0.4,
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "What's your monthly income?",
                    style: AppTypography.display1.copyWith(
                      color: AppColors.cloudWhite,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "This helps us create a balanced structure for your spending and savings",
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

            const SizedBox(height: 132),

            //Income Input (styled like OnboardingOptionButton)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 24),
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: AppColors.cloudWhite.withValues(alpha: 0.5),
                    width: 1,
                  ),
                ),
                child: Center(
                  child: TextField(
                    controller: _incomeController,
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    style: AppTypography.label1.copyWith(
                      color: AppColors.cloudWhite,
                    ),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: "50000",
                      hintStyle: AppTypography.label1.copyWith(
                        color: AppColors.cloudWhite.withValues(alpha: 0.3),
                      ),
                      contentPadding: EdgeInsets.zero,
                      isDense: true,
                    ),
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  ),
                ),
              ),
            ),

            const Spacer(),

            // --- BOTTOM BUTTONS (Sticky) ---
            OnboardingBottomBar(
              onContinue: () {
                if (_incomeController.text.isNotEmpty) {
                  Navigator.push(
                    context,
                    PageAnimationOnboarding(
                      page: OnboardingQuestion3(userType: widget.userType),
                    ),
                  );
                } else {
                  showToastMessage(context, 'Please enter your income');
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
