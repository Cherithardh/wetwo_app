import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:wetwo_app/Design%20System/colors.dart';
import 'package:wetwo_app/Design System/typography.dart';
import 'package:wetwo_app/Components/icon_button.dart';
import 'package:wetwo_app/main.dart';
import 'package:wetwo_app/Components/error_message.dart';
import 'user_data_screen.dart';

class OtpScreen extends StatefulWidget {
  final String email;

  const OtpScreen({super.key, required this.email});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  // Controllers for each OTP digit
  final List<TextEditingController> _controllers = List.generate(
    6,
    (index) => TextEditingController(),
  );

  // Focus nodes for each OTP digit
  final List<FocusNode> _focusNodes = List.generate(6, (index) => FocusNode());

  // Timer for resend code
  int _secondsRemaining = 60;
  bool _canResend = false;
  bool _codeSent = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        setState(() {
          _secondsRemaining--;
        });
      } else {
        setState(() {
          _canResend = true;
        });
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (var controller in _controllers) {
      controller.dispose();
    }
    for (var focusNode in _focusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }

  // Focus on first empty box
  void _focusFirstEmptyBox() {
    for (int i = 0; i < 6; i++) {
      if (_controllers[i].text.isEmpty) {
        _focusNodes[i].requestFocus();
        return;
      }
    }
  }

  String _getOtpCode() {
    return _controllers.map((controller) => controller.text).join();
  }

  Future<void> _verifyOtp() async {
    final otpCode = _getOtpCode();

    if (otpCode.length != 6) {
      showErrorMessage(context, 'Please enter all 6 digits');
      return;
    }
    try {
      await supabase.auth.verifyOTP(
        email: widget.email,
        token: otpCode,
        type: OtpType.email,
      );

      // Success! Navigate to UserDataScreen
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) =>
              UserDataScreen(email: widget.email, name: '', profilePicture: ''),
        ),
      );
    } catch (error) {
      // Clear all OTP fields
      for (var controller in _controllers) {
        controller.clear();
      }

      // Focus first box
      _focusNodes[0].requestFocus();

      showErrorMessage(context, 'Invalid OTP code. Please try again.');
    }
  }

  Future<void> _resendOtp() async {
    // Clear all OTP fields
    for (var controller in _controllers) {
      controller.clear();
    }

    // Focus first box
    _focusNodes[0].requestFocus();

    // Reset timer immediately for better UX
    setState(() {
      _secondsRemaining = 60;
      _canResend = false;
    });
    _startTimer();

    try {
      await supabase.auth.signInWithOtp(email: widget.email);

      // Show success message after email is sent
      setState(() {
        _codeSent = true;
      });

      // Hide success message after 3 seconds
      Future.delayed(const Duration(seconds: 3), () {
        if (mounted) {
          setState(() {
            _codeSent = false;
          });
        }
      });
    } catch (error) {
      showErrorMessage(context, 'Failed to resend: $error');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16.0),
          child: AppIconButton(
            icon: Icons.chevron_left,
            onTap: () => Navigator.pop(context),
            isSmall: true,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),
                    // Text Wrapper
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Verify your Email',
                          style: AppTypography.display1.copyWith(
                            color: AppColors.primaryText,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          '6-digit code sent to ${widget.email}',
                          style: AppTypography.label2.copyWith(
                            color: AppColors.primaryText.withValues(
                              alpha: 0.60,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 36),
                    // OTP Input Boxes
                    GestureDetector(
                      onTap: _focusFirstEmptyBox,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: List.generate(
                            6,
                            (index) => _buildOtpBox(index),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    // Resend code timer
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GestureDetector(
                          onTap: _canResend ? _resendOtp : null,
                          child: Text(
                            _canResend
                                ? 'Resend code'
                                : 'Resend code in $_secondsRemaining seconds',
                            style: AppTypography.caption1.copyWith(
                              color: _canResend
                                  ? AppColors.purple
                                  : AppColors.primaryText.withValues(
                                      alpha: 0.60,
                                    ),
                            ),
                          ),
                        ),
                        if (_codeSent)
                          Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Text(
                              'Code sent!',
                              style: AppTypography.caption1.copyWith(
                                color: AppColors.green,
                                fontSize: 12,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          // Bottom Button
          Padding(
            padding: EdgeInsets.fromLTRB(
              20,
              16,
              20,
              MediaQuery.of(context).padding.bottom + 20,
            ),
            child: SizedBox(
              width: double.infinity,
              height: 46,
              child: ElevatedButton(
                onPressed: () {
                  _verifyOtp();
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
                  'Verify Mail',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Helvetica Neue',
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOtpBox(int index) {
    return GestureDetector(
      onTap: _focusFirstEmptyBox,
      child: Container(
        width: 41,
        height: 50,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(10),
        ),
        child: TextField(
          controller: _controllers[index],
          focusNode: _focusNodes[index],
          textAlign: TextAlign.center,
          keyboardType: TextInputType.number,
          maxLength: 1,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          decoration: const InputDecoration(
            border: InputBorder.none,
            counterText: '',
          ),
          onTap: () {
            // Prevent default focus behavior
            _focusFirstEmptyBox();
          },
          onChanged: (value) {
            if (value.isNotEmpty) {
              // Move to next box if not last
              if (index < 5) {
                _focusNodes[index + 1].requestFocus();
              } else {
                // Last box - unfocus keyboard
                _focusNodes[index].unfocus();
              }
            } else if (value.isEmpty && index > 0) {
              // Move to previous box on delete
              _focusNodes[index - 1].requestFocus();
            }
          },
        ),
      ),
    );
  }
}
