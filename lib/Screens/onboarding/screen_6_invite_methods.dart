import 'package:flutter/material.dart';
import 'screen_7_connected.dart'; // Import Screen 7 to navigate there

class OnboardingScreen6InviteMethods extends StatefulWidget {
  const OnboardingScreen6InviteMethods({super.key});

  @override
  State<OnboardingScreen6InviteMethods> createState() =>
      _OnboardingScreen6InviteMethodsState();
}

class _OnboardingScreen6InviteMethodsState
    extends State<OnboardingScreen6InviteMethods> {
  final TextEditingController _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      resizeToAvoidBottomInset:
          false, // Keeps layout stable when keyboard opens
      body: SafeArea(
        child: Column(
          children: [
            // --- TOP BAR ---
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.only(left: 16, right: 32),
              child: Row(
                children: [
                  // Back Button
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: const Color(
                          0xFFFFFFFF,
                        ).withValues(alpha: 0.1), // #FFFFFF1A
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

                  // Title
                  const Text(
                    "Invite Partner",
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: "Geist",
                      fontSize: 26,
                      fontWeight: FontWeight.w700, // Bold
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // --- MAIN CONTENT ---
            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // 1. Search Bar
                      Container(
                        width: 305,
                        height: 50,
                        decoration: BoxDecoration(
                          color: const Color(
                            0xFF211F26,
                          ).withValues(alpha: 0.93), // #211F26ED
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: TextField(
                          controller: _emailController,
                          style: const TextStyle(color: Colors.white),
                          decoration: const InputDecoration(
                            hintText: "Search by Email",
                            hintStyle: TextStyle(
                              color: Color(0xFF8E8E93), // Placeholder Grey
                              fontFamily: "Geist",
                              fontSize: 14,
                            ),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 14,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 32),

                      // 2. "OR" Divider
                      const Text(
                        "OR",
                        style: TextStyle(
                          color: Colors.white,
                          fontFamily: "Geist",
                          fontSize: 20,
                          fontWeight: FontWeight.w500, // Medium
                        ),
                      ),

                      const SizedBox(height: 32),

                      // 3. WhatsApp Button
                      SizedBox(
                        width: 305,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () {
                            // TODO: Implement WhatsApp invite
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const OnboardingScreen7Connected(
                                      partnerName: "Arjun",
                                    ),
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
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text(
                                "Invite via WhatsApp",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  fontFamily: "Geist",
                                ),
                              ),
                              const SizedBox(width: 8),
                              Image.asset(
                                'assets/images/whatsapp_icon.png',
                                width: 20,
                                height: 20,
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

            // --- BOTTOM BUTTON ---
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
              child: SizedBox(
                width: 353,
                height: 45,
                child: ElevatedButton(
                  onPressed: () {
                    // Navigate to the final "Connected" Screen
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const OnboardingScreen7Connected(
                          partnerName: "Arjun",
                        ),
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
                    "Continue",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600, // Medium
                      fontFamily: "Geist",
                    ),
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
