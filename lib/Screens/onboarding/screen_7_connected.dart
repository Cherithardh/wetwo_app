import 'package:flutter/material.dart';
import 'screen_question_5.dart'; // Import Question 5
import 'package:wetwo_app/Design System/colors.dart';
// import '../home_screen.dart'; // No longer needed here directly

class OnboardingScreen7Connected extends StatelessWidget {
  final String partnerName; // Dynamic name support

  const OnboardingScreen7Connected({
    super.key,
    this.partnerName = "Arjun", // Default name if none provided
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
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
                    "You’re Connected",
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: "Geist",
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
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
                          "You’re Connected with $partnerName 💕",
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontFamily: "Geist",
                            fontSize: 26,
                            fontWeight: FontWeight.w700,
                            height: 1.1,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          "Managing money together just got easier. Track spending, save for what matters, and build the future you both dream of",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: AppColors.cloudWhite.withValues(alpha: 0.76),
                            fontFamily: "Geist",
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // --- BOTTOM BUTTON ---
            Container(
              width: double.infinity,
              height: 106,
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 10),
              decoration: const BoxDecoration(
                color: AppColors.onyx,
                border: Border(
                  top: BorderSide(color: AppColors.darkGrey, width: 1),
                ),
              ),
              child: Column(
                children: [
                  SizedBox(
                    width: 353,
                    height: 45,
                    child: ElevatedButton(
                      onPressed: () {
                        // UPDATED: Go to Question 5 instead of Home
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const OnboardingScreenQuestion5(),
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
                        "Let's Get Started",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600, // Medium
                          fontFamily: "Geist",
                        ),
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
