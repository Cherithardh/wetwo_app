import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:wetwo_app/main.dart';
import 'package:wetwo_app/constants/app_icons.dart';
import 'user_data_screen.dart';
import 'otp_screen.dart';
import 'package:wetwo_app/Components/feedback/toast_message.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  // Helper function to validate email format
  bool _isValidEmail(String email) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(email);
  }

  void _onContinue() {
    // Get email from text field
    final email = _emailController.text.trim();

    //error msg if email field is left empty or invalid format
    if (email.isEmpty || !_isValidEmail(email)) {
      showToastMessage(context, 'Please enter a valid email', type: 'error');
      return;
    }

    // Navigate to otp screen with email
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => OtpScreen(email: email)),
    );
    supabase.auth.signInWithOtp(email: email).catchError((error) {
      print('Failed to send OTP: $error');
    });
  }

  Future<void> _onGoogleSignIn() async {
    try {
      final response = await supabase.auth.signInWithOAuth(
        OAuthProvider.google,
      );

      if (response == true) {
        final user = supabase.auth.currentUser;
        final email = user?.email ?? 'No email';
        final name =
            user?.userMetadata?['full_name'] ??
            user?.userMetadata?['name'] ??
            'No name';
        final profilePicture =
            user?.userMetadata?['avatar_url'] ??
            user?.userMetadata?['picture'] ??
            '';

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => UserDataScreen(
              email: email,
              name: name,
              profilePicture: profilePicture,
            ),
          ),
        );
      }
    } catch (error) {
      print('Sign in failed: $error');
    }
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
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.go,
                  onSubmitted: (_) => _onContinue(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontFamily: 'Helvetica Neue',
                    fontSize: 16,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Email',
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
    return SvgPicture.asset(AppIcons.merchantGoogle, width: 20, height: 20);
  }
}
