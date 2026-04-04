import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kino/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:kino/features/auth/presentation/bloc/auth_state.dart';
import 'package:kino/features/auth/presentation/holder_screen.dart';
import 'package:kino/features/home/presentation/home_screen.dart';
import 'package:kino/features/auth/presentation/login_screen.dart';
import 'package:kino/features/landing/landing_screen.dart';

class AllRoutes {
  static const String landing = '/landing';
  static const String login = '/login';
  static const String home = '/home';
  static const String holder = '/';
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
      case AllRoutes.holder:
        return MaterialPageRoute(builder: (b) {
          return const HolderScreen();
        });
      case AllRoutes.login:
        return MaterialPageRoute(
          builder: (b) {
            return const LoginScreen();
          },
        );
      case AllRoutes.home:
        return MaterialPageRoute(builder: (b) {
          final state = b.read<AuthBloc>().state;
          if (state is AuthAuthenticated) {
            return const HomeScreen();
          }
          return const LoginScreen();
        });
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
