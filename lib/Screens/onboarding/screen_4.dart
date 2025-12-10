import 'package:flutter/material.dart';
import 'screen_5_invite_partner.dart'; // Import Screen 5

class OnboardingScreen4Partner extends StatefulWidget {
  const OnboardingScreen4Partner({super.key});

  @override
  State<OnboardingScreen4Partner> createState() =>
      _OnboardingScreen4PartnerState();
}

class _OnboardingScreen4PartnerState extends State<OnboardingScreen4Partner> {
  final Set<String> _selectedOptions = {};

  final List<String> _options = [
    "Buy a home",
    "Go for a Vacation",
    "Plan for Children Education",
    "Retirement Fund",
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
                        color: const Color(0xFFFFFFFF).withOpacity(0.1),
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

                  // Progress Bar (~80% filled)
                  Expanded(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        return Container(
                          height: 3,
                          decoration: BoxDecoration(
                            color: Colors.grey[800],
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Container(
                              width: constraints.maxWidth * 0.8,
                              height: 3,
                              decoration: BoxDecoration(
                                color: Colors.white,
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

            const SizedBox(height: 40),

            // --- HEADER TEXT ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "What do you and your partner want to achieve financially?",
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: "Geist",
                      fontSize: 32,
                      fontWeight: FontWeight.w700,
                      height: 1.0,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "Select all that apply:",
                    style: TextStyle(
                      color: const Color(0xFFFFFFFF).withOpacity(0.7),
                      fontFamily: "Geist",
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // --- OPTIONS LIST ---
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                itemCount: _options.length,
                separatorBuilder: (_, __) => const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  final option = _options[index];
                  final isSelected = _selectedOptions.contains(option);
                  return _buildOptionButton(option, isSelected);
                },
              ),
            ),

            // --- BOTTOM BUTTONS ---
            Container(
              width: double.infinity,
              height: 160,
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 10),
              decoration: const BoxDecoration(
                color: Color(0xFF010101),
                border: Border(
                  top: BorderSide(color: Color(0xFF1E1E20), width: 1),
                ),
              ),
              child: Column(
                children: [
                  SizedBox(
                    width: 353,
                    height: 46,
                    child: ElevatedButton(
                      onPressed: () {
                        // PARTNER FLOW: Go to Screen 5 (Invite)
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const OnboardingScreen5InvitePartner(),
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
                          fontWeight: FontWeight.w600,
                          fontFamily: "Geist",
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  GestureDetector(
                    onTap: () {
                      // Skip -> Go to Screen 5 or Home?
                      // Typically skipping personalization still asks to invite partner,
                      // or goes straight to Screen 5.
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const OnboardingScreen5InvitePartner(),
                        ),
                      );
                    },
                    child: const Text(
                      "Skip Personalisation",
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

  Widget _buildOptionButton(String text, bool isSelected) {
    return GestureDetector(
      onTap: () => _toggleSelection(text),
      child: Container(
        height: 69,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? Colors.white : const Color(0xFF333333),
            width: 1,
          ),
        ),
        child: Center(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontFamily: "Geist",
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
