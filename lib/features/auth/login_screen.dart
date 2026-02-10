import 'package:flutter/material.dart';
import 'package:kino/common/buttons/primarybutton.dart';
import 'package:url_launcher/url_launcher.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  Future<void> _openAniListSignup() async {
    final uri = Uri.parse('https://anilist.co/signup');
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/anime_bg.jpg',
              fit: BoxFit.cover,
            ),
          ),

          Positioned.fill(
            child: Container(
              color: const Color.fromARGB(255, 22, 55, 90).withValues(alpha: 0.9),
            ),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  const SizedBox(height: 48),

                  const Text(
                    'W E L C O M E   T O   K I N O',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 23,
                      color: Color.fromARGB(255, 232, 232, 232),
                      letterSpacing: 2,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Track your anime using AniList',
                    style: TextStyle(color: Colors.white60),
                  ),

                  const Spacer(),

                  PrimaryButton(
                    text: 'Continue with AniList',
                    onPressed: () {
                    },
                  ),

                  const SizedBox(height: 24),

                  GestureDetector(
                    onTap: _openAniListSignup,
                    child: const Text(
                      "Don’t have an AniList account? Sign up",
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  const Spacer(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
