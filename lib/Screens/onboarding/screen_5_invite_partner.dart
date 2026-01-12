import 'package:flutter/material.dart';
import 'screen_6_invite_methods.dart'; // To Invite Methods
import 'screen_question_5.dart'; // UPDATED: To Referral Question
import 'package:wetwo_app/Design System/colors.dart';

class OnboardingScreen5InvitePartner extends StatelessWidget {
  const OnboardingScreen5InvitePartner({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        bottom: false, // Don't apply safe area to bottom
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
                  const SizedBox(width: 24),
                  const Text(
                    "Invite Your Partner",
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: "Geist",
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                      height: 1.0,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // --- ILLUSTRATION & TEXT ---
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  children: [
                    Container(
                      width: 345,
                      height: 380,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        image: const DecorationImage(
                          image: AssetImage(
                            "assets/images/invite_partner_illustration.png",
                          ),
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),
                    Column(
                      children: [
                        const Text(
                          "Build your future, together",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontFamily: "Geist",
                            fontSize: 26,
                            fontWeight: FontWeight.w700,
                            height: 28 / 26,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          "Managing your finances is so much easier (and much more fun) together. Invite your partner to share the journey, see the big picture and turn your biggest dreams into a reality",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: AppColors.cloudWhite.withValues(alpha: 0.76),
                            fontFamily: "Geist",
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // --- BOTTOM BUTTONS (Sticky) ---
            Container(
              width: double.infinity,
              padding: EdgeInsets.fromLTRB(
                20,
                16,
                20,
                MediaQuery.of(context).padding.bottom + 20,
              ),
              decoration: const BoxDecoration(
                color: AppColors.onyx,
                border: Border(
                  top: BorderSide(color: AppColors.darkGrey, width: 1),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Invite Partner Button
                  SizedBox(
                    width: 353,
                    height: 46,
                    child: ElevatedButton(
                      onPressed: () {
                        // Navigate to Invite Methods (Normal Flow)
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const OnboardingScreen6InviteMethods(),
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
                        "Invite Partner",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          fontFamily: "Geist",
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Maybe Later Button
                  GestureDetector(
                    onTap: () {
                      // UPDATED LOGIC: Go to Question 5 (Referral) instead of Home
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const OnboardingScreenQuestion5(),
                        ),
                      );
                    },
                    child: const Text(
                      "Maybe Later",
                      style: TextStyle(
                        color: Colors.white70,
                        fontFamily: "Geist",
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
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
}
