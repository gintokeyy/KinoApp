import 'package:flutter/material.dart';
import 'package:kino/features/auth/login_screen.dart';

import 'package:kino/features/landing/landing_screen.dart';

class AllRoutes {
  static const String landing = '/landing';
  static const String login = '/login';
  static const String register = '/register';
}

class KinoRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AllRoutes.landing:
        return MaterialPageRoute(
          builder: (b) {
            return const LandingScreen();
          },
        );
      case AllRoutes.login:
        return MaterialPageRoute(
          builder: (b) {
            return const LoginScreen();
          },
        );
      default:
        return MaterialPageRoute(
          builder: (b) {
            return const Scaffold(
              body: Center(child: Text('Route Not Found!')),
            );
          },
        );
    }
  }
}
