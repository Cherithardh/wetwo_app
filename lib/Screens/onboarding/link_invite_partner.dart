import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wetwo_app/Design%20System/typography.dart';
import 'feedback_q1.dart'; // Import Screen Question 5 to navigate there
import 'package:wetwo_app/Design System/colors.dart';
import 'components/back_button_onboarding.dart';
import 'components/page_animation_onboarding.dart';

class InvitePartnerLink extends StatefulWidget {
  const InvitePartnerLink({super.key});

  @override
  State<InvitePartnerLink> createState() => _InvitePartnerLinkState();
}

class _InvitePartnerLinkState extends State<InvitePartnerLink> {
  final TextEditingController _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.onyx,
      resizeToAvoidBottomInset: false,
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
                    "Invite Partner",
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

            const SizedBox(height: 160),

            // --- MAIN CONTENT ---
            Expanded(
              child: SingleChildScrollView(
                child: SizedBox(
                  width: 353,
                  child: Column(
                    children: [
                      // 1. Email Section
                      Column(
                        children: [
                          Text(
                            "If your partner is already using WeTwo:",
                            textAlign: TextAlign.center,
                            style: AppTypography.paragraph.copyWith(
                              color: AppColors.cloudWhite.withValues(
                                alpha: 0.40,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          // TODO: Implement search functionality
                          // Search through database and try to click the user for inviting
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.blueish.withValues(alpha: 0.90),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: TextField(
                              controller: _emailController,
                              style: AppTypography.caption1.copyWith(
                                color: AppColors.cloudWhite,
                              ),
                              decoration: InputDecoration(
                                isDense: true,
                                contentPadding: EdgeInsets.zero,
                                border: InputBorder.none,
                                hintText: "Search by email",
                                hintStyle: AppTypography.caption1.copyWith(
                                  color: AppColors.cloudWhite.withValues(
                                    alpha: 0.30,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 48),

                      // 2. "OR" Divider
                      Text(
                        "OR",
                        textAlign: TextAlign.center,
                        style: AppTypography.heading3.copyWith(
                          color: AppColors.cloudWhite.withValues(alpha: 0.30),
                        ),
                      ),

                      const SizedBox(height: 48),

                      // 3. WhatsApp Button
                      GestureDetector(
                        onTap: () {
                          // TODO: Implement WhatsApp invite
                          // Implement deep link and whatsapp connection
                          debugPrint("Invite via Whatsapp pressed");
                          Navigator.push(
                            context,
                            PageAnimationOnboarding(
                              page: const OnboardingFeedbackQuestion1(
                                userType: 2,
                              ),
                            ),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: AppColors.cloudWhite,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Invite via Whatsapp",
                                textAlign: TextAlign.center,
                                style: AppTypography.heading3.copyWith(
                                  color: AppColors.onyx,
                                ),
                              ),
                              const SizedBox(width: 4),
                              SvgPicture.asset(
                                'assets/icons/other/whatsapp.svg',
                                width:
                                    24, // Assuming slightly larger matching text size, usually 24px fits 20px text well
                                height: 24,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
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
