import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:kino/app/kino_router.dart';
import 'package:kino/theme/app_text_style.dart';

class LandingScreen extends StatefulWidget {
  const LandingScreen({super.key});

  @override
  State<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends State<LandingScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 14),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          AnimatedBuilder(
            animation: controller,
            builder: (context, b) {
              final t = controller.value;

              return Container(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment(
                      lerpDouble(-0.8, 0.8, t)!,
                      lerpDouble(-0.6, 0.6, t)!,
                    ),
                    radius: 1.5,
                    colors: const [
                      Color(0xFF00B2FF),
                      Color(0xFF3B47F5),
                      Color(0xFF090E2C),
                    ],
                  ),
                ),
              );
            },
          ),

          SafeArea(
            child: Center(
              child: FadeTransition(
                opacity: CurvedAnimation(
                  parent: controller,
                  curve: const Interval(0.0, 0.3, curve: Curves.easeOut),
                ),
                child: Column(
                  children: [
                    const SizedBox(
                      height: 40,
                    ),
                    Text('K   I   N   O', style: AppTextStyle.appTitle),

                    const SizedBox(height: 12),

                    Text(
                      'Track what you watch!',
                      style: AppTextStyle.bodySecondary,
                      textAlign: TextAlign.center,
                    ),

                    const Spacer(),

                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, AllRoutes.login);
                      },
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(20),
                              splashColor: Colors.white.withValues(alpha: 0.25),
                              highlightColor: Colors.white.withValues(alpha: 0.12),
                              onTap: () {
                                Navigator.pushNamed(context, AllRoutes.login);
                              },
                              child: Container(
                                width: 200,
                                height: 80,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 48,
                                  vertical: 16,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.08),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: Colors.white.withValues(alpha: 0.2),
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    'S T A R T',
                                    style: TextStyle(
                                      fontSize: 23
                                    ),
                                  ),
                                )
                              ),
                            ),
                          ),
                        ),
                      ),

                    ),
                    const Spacer(),
                    Text(
                      'S T A R T   T O   B E G I N', 
                      style: AppTextStyle.tapToBegin,
                    ),
                    const SizedBox(
                      height: 40,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
