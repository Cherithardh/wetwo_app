import 'package:flutter/material.dart';

/// A custom route that provides a smooth fade transition (crossfade)
/// matching the Figma "Smart Animate" -> Linear -> 500ms spec.
class PageAnimationOnboarding extends PageRouteBuilder {
  final Widget page;

  PageAnimationOnboarding({required this.page})
    : super(
        pageBuilder: (context, animation, secondaryAnimation) => page,
        transitionDuration: const Duration(milliseconds: 400),
        reverseTransitionDuration: const Duration(milliseconds: 400),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          // Pure crossfade (fade out old, fade in new)
          return FadeTransition(
            opacity: CurvedAnimation(parent: animation, curve: Curves.linear),
            child: child,
          );
        },
      );
}
