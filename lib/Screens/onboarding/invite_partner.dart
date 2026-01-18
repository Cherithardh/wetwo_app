import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wetwo_app/Design%20System/typography.dart';
import 'link_invite_partner.dart'; // To Invite Methods
import 'feedback_q1.dart'; // UPDATED: To Referral Question
import 'package:wetwo_app/Design System/colors.dart';
import 'components/back_button_onboarding.dart';
import 'components/bottom_bar_onboarding.dart';
import 'components/page_animation_onboarding.dart';

class InvitePartnerScreen extends StatelessWidget {
  const InvitePartnerScreen({super.key});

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
              child: Row(
                children: [
                  OnboardingBackButton(),
                  SizedBox(width: 24),
                  Text(
                    "Invite Your Partner",
                    style: TextStyle(
                      color: AppColors.cloudWhite,
                      fontSize: 26,
                      fontFamily: 'Geist',
                      fontWeight: FontWeight.w700,
                      fontFeatures: [
                        FontFeature.disable('liga'),
                        FontFeature.disable('clig'),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            //ILLUSTRATION
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  children: [
                    Container(
                      // align-self: stretch equivalent in Column defaults to stretch or use double.infinity
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 20,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE9ECF9),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: SvgPicture.asset(
                        "assets/illustrations/Invite Partner Illustration.svg",
                        height: 370,
                        fit: BoxFit.fitHeight,
                      ),
                    ),
                    const SizedBox(height: 28),
                    Column(
                      children: [
                        const Text(
                          "Build your future, together",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: AppColors.cloudWhite,
                            fontSize: 26,
                            fontFamily: 'Geist',
                            fontWeight: FontWeight.w700,
                            fontFeatures: [
                              FontFeature.disable('liga'),
                              FontFeature.disable('clig'),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          "Managing your finances is so much easier (and much more fun) together. Invite your partner to share the journey, see the big picture and turn your biggest dreams into a reality",
                          textAlign: TextAlign.center,
                          style: AppTypography.caption1.copyWith(
                            color: AppColors.cloudWhite.withValues(alpha: 0.70),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // --- BOTTOM BUTTONS (Sticky) ---
            OnboardingBottomBar(
              continueText: 'Invite Partner',
              onContinue: () {
                Navigator.push(
                  context,
                  PageAnimationOnboarding(page: const InvitePartnerLink()),
                );
              },
              skipText: 'Maybe Later',
              onSkip: () {
                Navigator.push(
                  context,
                  PageAnimationOnboarding(
                    page: const OnboardingFeedbackQuestion1(userType: 2),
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
