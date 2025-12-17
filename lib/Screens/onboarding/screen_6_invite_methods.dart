import 'package:flutter/material.dart';
import 'screen_7_connected.dart'; // Import Screen 7 to navigate there
import 'package:wetwo_app/Design System/colors.dart';

class OnboardingScreen6InviteMethods extends StatefulWidget {
  const OnboardingScreen6InviteMethods({super.key});

  @override
  State<OnboardingScreen6InviteMethods> createState() =>
      _OnboardingScreen6InviteMethodsState();
}

class _OnboardingScreen6InviteMethodsState
    extends State<OnboardingScreen6InviteMethods> {
  final TextEditingController _emailController = TextEditingController();
  final PageController _pageController = PageController(
    viewportFraction: 0.7,
  ); // Shows side cards
  int _currentPage = 0;

  // Placeholder colors for the card carousel (you can replace these with images later)
  final List<Color> _cards = [
    AppColors.cloudWhite, // White
    const Color(0xFFE0E0E0), // Light Grey
    const Color(0xFFBDBDBD), // Darker Grey
  ];

  @override
  void dispose() {
    _emailController.dispose();
    _pageController.dispose();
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
                        ).withOpacity(0.1), // #FFFFFF1A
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
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // 1. Search Bar
                    Container(
                      width: 305,
                      height: 50,
                      decoration: BoxDecoration(
                        color: const Color(
                          0xFF211F26,
                        ).withOpacity(0.93), // #211F26ED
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

                    // 3. WhatsApp Section
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                          // Title with Icon
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              Text(
                                "Invite via WhatsApp",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontFamily: "Geist",
                                  fontSize: 22,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              SizedBox(width: 8),
                              Icon(
                                Icons.message,
                                color: Color(0xFF25D366),
                                size: 24,
                              ), // WhatsApp Green
                            ],
                          ),
                          const SizedBox(height: 12),
                          // Subtitle
                          const Text(
                            "Choose a card to send on WhatsApp. It's time to start your financial journey, together!",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Color(0xFFB0B0B0), // ~70% Opacity
                              fontFamily: "Geist",
                              fontSize: 16,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),

                    // 4. Swipeable Card Carousel
                    SizedBox(
                      height: 220,
                      child: PageView.builder(
                        controller: _pageController,
                        itemCount: _cards.length,
                        onPageChanged: (index) {
                          setState(() => _currentPage = index);
                        },
                        itemBuilder: (context, index) {
                          return AnimatedBuilder(
                            animation: _pageController,
                            builder: (context, child) {
                              // Calculate scale for the active card effect
                              double value = 1.0;
                              if (_pageController.position.haveDimensions) {
                                value = _pageController.page! - index;
                                value = (1 - (value.abs() * 0.3)).clamp(
                                  0.0,
                                  1.0,
                                );
                              } else {
                                value = (index == _currentPage) ? 1.0 : 0.7;
                              }

                              return Center(
                                child: SizedBox(
                                  height: Curves.easeOut.transform(value) * 220,
                                  width: Curves.easeOut.transform(value) * 250,
                                  child: child,
                                ),
                              );
                            },
                            child: Container(
                              margin: const EdgeInsets.symmetric(
                                horizontal: 10,
                              ),
                              decoration: BoxDecoration(
                                color: _cards[index],
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 16),

                    // 5. Page Indicators (Dots)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(_cards.length, (index) {
                        return Container(
                          width: 8,
                          height: 8,
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: _currentPage == index
                                ? Colors.white
                                : Colors.white.withOpacity(0.3),
                          ),
                        );
                      }),
                    ),

                    const SizedBox(height: 20),
                  ],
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
