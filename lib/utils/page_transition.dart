import 'package:flutter/material.dart';

class PageTransitionAnimation {
  static Route fade(Widget page) {
    return PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 400),
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, animation, __, child) =>
          FadeTransition(opacity: animation, child: child),
    );
  }

  static Route slideLeft(Widget page) {
    return PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 400),
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, animation, __, child) {
        final offsetAnim = Tween(begin: const Offset(1, 0), end: Offset.zero)
            .animate(animation);
        return SlideTransition(position: offsetAnim, child: child);
      },
    );
  }

  static Route slideUp(Widget page) {
    return PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 400),
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, animation, __, child) {
        final offsetAnim = Tween(begin: const Offset(0, 1), end: Offset.zero)
            .animate(animation);
        return SlideTransition(position: offsetAnim, child: child);
      },
    );
  }
}
