import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'screen_1.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _phoneController = TextEditingController();

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  void _onContinue() {
    // Navigate to onboarding screen
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const OnboardingScreen1()),
    );
  }

  void _onGoogleSignIn() {
    // TODO: Implement Google Sign In
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const OnboardingScreen1()),
    );
  }

  void _onAppleSignIn() {
    // TODO: Implement Apple Sign In
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const OnboardingScreen1()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              const SizedBox(height: 60),

              // App Logo/Title
              const Text(
                'WeTwo',
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: 'Helvetica Neue',
                  fontSize: 48,
                  fontWeight: FontWeight.w700,
                ),
              ),

              const SizedBox(height: 24),

              // Subtitle
              const Text(
                'Log in or sign up',
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: 'Helvetica Neue',
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ),

              const SizedBox(height: 32),

              // Phone Number Input
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFF333333), width: 1),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: TextField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  style: const TextStyle(
                    color: Colors.white,
                    fontFamily: 'Helvetica Neue',
                    fontSize: 16,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Phone number',
                    hintStyle: TextStyle(
                      color: Colors.white.withOpacity(0.5),
                      fontFamily: 'Helvetica Neue',
                      fontSize: 16,
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 16,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Continue Button
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: _onContinue,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Continue',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Helvetica Neue',
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // "or" divider
              Text(
                'or',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.7),
                  fontFamily: 'Helvetica Neue',
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 24),

              // Continue with Google
              _buildSocialButton(
                onPressed: _onGoogleSignIn,
                icon: _buildGoogleIcon(),
                label: 'Continue with Google',
              ),

              const SizedBox(height: 12),

              // Continue with Apple
              _buildSocialButton(
                onPressed: _onAppleSignIn,
                icon: const Icon(Icons.apple, color: Colors.white, size: 20),
                label: 'Continue with Apple',
              ),

              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSocialButton({
    required VoidCallback onPressed,
    required Widget icon,
    required String label,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.transparent,
          side: const BorderSide(color: Color(0xFF333333), width: 1),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            icon,
            const SizedBox(width: 12),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontFamily: 'Helvetica Neue',
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGoogleIcon() {
    return SvgPicture.asset(
      'assets/icons/google_logo.svg',
      width: 20,
      height: 20,
    );
  }
}
