import 'package:flutter/material.dart';
import 'package:kino/common/widgets/navbar.dart';
import 'package:kino/features/anime/presentation/anime_screen.dart';
import 'package:kino/features/home/presentation/home_screen.dart';
import 'package:kino/features/manga/presentation/manga_screen.dart';
import 'package:kino/features/profile/presentation/profile_screen.dart';
import 'package:kino/features/search/presentation/search_screen.dart';

class KinoShell extends StatefulWidget {
  const KinoShell({super.key});

  @override
  State<KinoShell> createState() => _KinoShellState();
}

class _KinoShellState extends State<KinoShell> {
  int currentIndex = 0;
    static const List<Widget> _screens = [
    HomeScreen(),
    AnimeScreen(),
    MangaScreen(),
    SearchScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: IndexedStack(
        index: currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: Navbar(currentIndex: currentIndex, onTap: (index) => currentIndex = index),
    );
  }
}
