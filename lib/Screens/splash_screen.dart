import 'dart:async';
import 'package:flutter/material.dart';
import 'package:wetwo_app/Design%20System/colors.dart';
import 'package:wetwo_app/Screens/onboarding/login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Screen stays for 1 second then navigates
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(_createRoute());
      }
    });
  }

  Route _createRoute() {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) =>
          const LoginScreen(),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        // Smart animate ease in: smoothly go into the next screen
        const curve = Curves.easeIn;

        var curbedAnimation = CurvedAnimation(parent: animation, curve: curve);

        return FadeTransition(opacity: curbedAnimation, child: child);
      },
      transitionDuration: const Duration(
        milliseconds: 300,
      ), // Faster smoother transition
    );
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor:
          AppColors.background, // Using onyx/background from design system
      body: Center(
        child: Text(
          'WeTwo',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors.cloudWhite,
            fontFamily: 'Geist',
            fontSize: 44,
            fontWeight: FontWeight.w600,
            fontStyle: FontStyle.normal,
            height: 1.0, // Normal line height
            fontFeatures: [
              FontFeature.disable('liga'),
              FontFeature.disable('clig'),
            ],
          ),
        ),
      ),
    );
  }
}
