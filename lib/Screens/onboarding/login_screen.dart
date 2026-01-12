// Dart SDK
import 'dart:async';

// Flutter SDK
import 'package:flutter/material.dart';

// External packages
import 'package:supabase_flutter/supabase_flutter.dart';

// Local imports - design system
import 'package:wetwo_app/Design System/colors.dart';
import 'package:wetwo_app/Design System/typography.dart';

// Local imports - constants

// Local imports - components
import 'package:wetwo_app/Components/feedback/toast_message.dart';

// Local imports - screens
import 'package:wetwo_app/main.dart';
import 'package:wetwo_app/Screens/onboarding/otp_screen.dart';
import 'package:wetwo_app/Screens/onboarding/user_data_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  Timer? _debounceTimer;

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _emailController.dispose();
    super.dispose();
  }

  // Helper function to validate email format
  bool _isValidEmail(String email) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(email);
  }

  void _checkEmailExists(String email) {
    if (email.isEmpty) return;

    if (!_isValidEmail(email)) {
      showToastMessage(
        context,
        'Please enter a valid email address',
        type: 'error',
      );
      return;
    }
    debugPrint('Email format is valid: $email');
  }

  void _onEmailChanged(String value) {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 1500), () {
      _checkEmailExists(value.trim());
    });
  }

  void _onContinue() {
    final email = _emailController.text.trim();

    if (email.isEmpty || !_isValidEmail(email)) {
      showToastMessage(context, 'Please enter a valid email', type: 'error');
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => OtpScreen(email: email)),
    );
    supabase.auth.signInWithOtp(email: email).catchError((error) {
      debugPrint('Failed to send OTP: $error');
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

        if (mounted) {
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
      }
    } catch (error) {
      debugPrint('Sign in failed: $error');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              const SizedBox(height: 60),

              // App Logo/Title
              Text(
                'WeTwo',
                style: AppTypography.display1.copyWith(
                  color: AppColors.primaryText,
                  fontSize: 48,
                  fontWeight: FontWeight.w700,
                ),
              ),

              const SizedBox(height: 24),

              // Subtitle
              Text(
                'Log in or sign up',
                style: AppTypography.heading3.copyWith(
                  color: AppColors.primaryText,
                ),
              ),

              const SizedBox(height: 32),

              // Email Input
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.spaceCrayon, width: 1),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: TextField(
                  controller: _emailController,
                  onChanged: _onEmailChanged,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.go,
                  onSubmitted: (_) => _onContinue(),
                  style: AppTypography.label1.copyWith(
                    color: AppColors.primaryText,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Email',
                    hintStyle: AppTypography.label1.copyWith(
                      color: AppColors.primaryText.withValues(alpha: 0.5),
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
                    backgroundColor: AppColors.cloudWhite,
                    foregroundColor: AppColors.background,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    'Continue',
                    style: AppTypography.label1.copyWith(
                      color: AppColors.background,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // "or" divider
              Text(
                'or',
                style: AppTypography.label2.copyWith(
                  color: AppColors.primaryText.withValues(alpha: 0.7),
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
          side: const BorderSide(color: AppColors.spaceCrayon, width: 1),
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
              style: AppTypography.label1.copyWith(
                color: AppColors.primaryText,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGoogleIcon() {
    // TODO: Replace with SVG asset when available
    return const Icon(
      Icons.login, // Placeholder
      color: AppColors.primaryText,
      size: 20,
    );
  }
}
