import 'package:flutter/material.dart';
import 'package:kino/features/auth/auth_screen.dart';
import 'package:kino/features/landing/landing_screen.dart';

class AllRoutes {
  static const String landing = '/landing';
  static const String auth = '/auth';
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
      case AllRoutes.auth:
        return MaterialPageRoute(
          builder: (b) {
            return const AuthScreen();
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
