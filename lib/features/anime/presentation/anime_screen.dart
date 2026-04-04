import 'package:flutter/material.dart';

class AnimeScreen extends StatelessWidget {
  const AnimeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          'Anime', style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}