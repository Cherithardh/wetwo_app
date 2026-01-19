// Dart SDK
import 'dart:async';

// Flutter SDK
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_sign_in/google_sign_in.dart';

// External packages
import 'package:supabase_flutter/supabase_flutter.dart';

// Local imports - design system
import 'package:wetwo_app/Design System/colors.dart';
import 'package:wetwo_app/Design System/typography.dart';

// Local imports - constants
import 'package:wetwo_app/constants/app_icons.dart';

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
    /// Web Client ID that you registered with Google Cloud.
    const webClientId =
        '761682927330-qcuf0nlee12it7be78pulqvu3uhtnhsk.apps.googleusercontent.com';

    /// iOS Client ID that you registered with Google Cloud.
    const iosClientId =
        '761682927330-o58ii9ee502th51h6k1vqf4kpobl1u76.apps.googleusercontent.com';

    // Google sign in on Android will work without providing the Android
    // Client ID registered on Google Cloud.

    final GoogleSignIn signIn = GoogleSignIn.instance;

    // At the start of your app, initialize the GoogleSignIn instance
    unawaited(
      signIn.initialize(clientId: iosClientId, serverClientId: webClientId),
    );

    //TODO: Implement login vs sign up logic
    //TODO: Keep user logged in after sign up / login
    try {
      // Perform the sign in
      final googleAccount = await signIn.authenticate();
      final googleAuthorization = await googleAccount.authorizationClient
          .authorizationForScopes([]);
      final googleAuthentication = googleAccount.authentication;
      final idToken = googleAuthentication.idToken;
      final accessToken = googleAuthorization?.accessToken;

      if (idToken == null) {
        throw 'No ID Token found.';
      }

      final response = await supabase.auth.signInWithIdToken(
        provider: OAuthProvider.google,
        idToken: idToken,
        accessToken: accessToken,
      );
      if (response.user != null && mounted) {
        final user = response.user!;

        // Extract details
        final email = user.email ?? '';
        final name =
            user.userMetadata?['full_name'] ??
            user.userMetadata?['name'] ??
            googleAccount.displayName ??
            '';
        final profilePicture =
            user.userMetadata?['avatar_url'] ??
            user.userMetadata?['picture'] ??
            googleAccount.photoUrl ??
            '';
        // Navigate to the next screen with these details
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => UserDataScreen(
              email: email,
              name: name, // Passed here
              profilePicture: profilePicture, // Passed here
            ),
          ),
        );
      }
    } catch (error) {
      // User cancelled the sign-in flow or an error occurred
      debugPrint('Google Sign-In cancelled or failed: $error');
      // Silently return - no action needed when user cancels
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
                  fontSize: 44,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 36),

              // Subtitle
              Text(
                'Log in or sign up',
                style: AppTypography.heading2.copyWith(
                  color: AppColors.primaryText,
                ),
              ),

              const SizedBox(height: 20),

              // Email Input
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.spaceCrayon, width: 1),
                  borderRadius: BorderRadius.circular(100),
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
                      horizontal: 24,
                      vertical: 16,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Continue Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _onContinue,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.cloudWhite,
                    foregroundColor: AppColors.background,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(100),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    'Continue',
                    style: AppTypography.label1.copyWith(
                      color: AppColors.onyx,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // "or" divider
              Text(
                'or',
                style: AppTypography.label1.copyWith(
                  color: AppColors.primaryText.withValues(alpha: 0.7),
                ),
              ),

              const SizedBox(height: 12),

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
      height: 50, // User requested height: 50px
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.transparent,
          side: BorderSide(
            color: AppColors.cloudWhite.withValues(alpha: 0.4),
            width: 1,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            icon,
            const SizedBox(width: 10), // User requested gap: 10px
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
    return SvgPicture.asset(AppIcons.google, width: 20, height: 20);
  }
}
