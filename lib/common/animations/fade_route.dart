import 'package:flutter/material.dart';

PageRoute slideFadeRoute(Widget route) {
  return PageRouteBuilder(
    transitionDuration: const Duration(milliseconds: 250),
    pageBuilder: (context, animation, secondaryAnimation) => route,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final slide = Tween(
        begin: const Offset(0.2, 0),
        end: Offset.zero,
      ).animate(animation);

      return SlideTransition(
        position: slide,
        child: FadeTransition(
          opacity: animation,
          child: child,
        ),
      );
    },
  );
}
