import 'package:flutter/material.dart';

class MangaScreen extends StatelessWidget {
  const MangaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text('Manga', style: TextStyle(color: Colors.white)),
      ),
    );
  }
}