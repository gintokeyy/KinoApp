import 'package:flutter/material.dart';
import 'package:kino/theme/app_colors.dart';
import 'package:kino/theme/app_text_style.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset('assets/images/anime_bg.jpg',
            fit: BoxFit.cover,)
          ),
          Positioned.fill(
            child: Container(
            color: const Color.fromARGB(255, 8, 17, 47).withValues(alpha: 0.8),
            )
          ),
          SafeArea(
            child: Center(
              child: Text(
                'Welcome to Kino',
                style: AppTextStyle.headline,
              ),
            )
          )
        ],
      ),
    );
  }
}