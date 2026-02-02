import 'package:flutter/material.dart';
import 'package:kino/app/kino_router.dart';
import 'package:kino/theme/app_text_style.dart';

class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Kino', style: AppTextStyle.appTitle),
              const SizedBox(height: 14),
              Text(
                'Track what you watch.',
                style: AppTextStyle.bodySecondary,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 14),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, AllRoutes.auth);
                },
                child: const Padding(
                  padding: EdgeInsetsGeometry.symmetric(
                    horizontal: 32,
                    vertical: 14,
                  ),
                  child: Text('START'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
