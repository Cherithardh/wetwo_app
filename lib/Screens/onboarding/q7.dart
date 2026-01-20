import 'package:flutter/material.dart';

// Design System
import 'package:wetwo_app/Design System/colors.dart';
import 'package:wetwo_app/Design System/typography.dart';

// Components
import 'components/back_button_onboarding.dart';
import 'components/bottom_bar_onboarding.dart';
import 'components/page_animation_onboarding.dart';

// Screens
import 'feedback_q1.dart';

class OnboardingScreen7Connected extends StatelessWidget {
  final String partnerName; // Dynamic name support

  const OnboardingScreen7Connected({
    super.key,
    this.partnerName = "Arjun", // Default name if none provided
  });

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
                  Text(
                    "You're Connected",
                    style: AppTypography.heading1.copyWith(
                      color: AppColors.cloudWhite,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // --- MAIN CONTENT ---
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  children: [
                    // Illustration
                    Container(
                      width: double.infinity,
                      height: 370,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        image: const DecorationImage(
                          image: AssetImage(
                            "assets/images/connected_illustration.png",
                          ),
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),

                    const SizedBox(height: 32),

                    // Text Wrapper
                    Column(
                      children: [
                        Text(
                          "You're Connected with $partnerName 💕",
                          textAlign: TextAlign.center,
                          style: AppTypography.heading1.copyWith(
                            color: AppColors.cloudWhite,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          "Managing money together just got easier. Track spending, save for what matters, and build the future you both dream of",
                          textAlign: TextAlign.center,
                          style: AppTypography.caption1.copyWith(
                            color: AppColors.cloudWhite.withValues(alpha: 0.76),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // --- BOTTOM BUTTON ---
            OnboardingBottomBar(
              continueText: "Let's Get Started",
              onContinue: () {
                Navigator.push(
                  context,
                  PageAnimationOnboarding(
                    page: const OnboardingFeedbackQuestion1(),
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
