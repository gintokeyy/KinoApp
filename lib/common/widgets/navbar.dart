// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:kino/common/widgets/navbar_item.dart';

import '../../theme/app_colors.dart';

class Navbar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  const Navbar({
    Key? key,
    required this.currentIndex,
    required this.onTap,
  }) : super(key: key);

  static const List<NavItem> _items = [
    NavItem(icon: Icons.home_sharp, label: 'Home'),
    NavItem(icon: Icons.movie_creation_sharp, label: 'Anime'),
    NavItem(icon: Icons.menu_book_sharp, label: 'Manga'),
    NavItem(icon: Icons.search_sharp, label: 'Search'),
    NavItem(icon: Icons.person_2_sharp, label: 'Profile')
  ];
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border(
          top: BorderSide(
            color: Colors.white.withValues(alpha: 0.06), 
            width: 1,
          )
        )
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(
          _items.length,
          (index) => NavbarItem(item: _items[index], isActive: currentIndex == index, onTap: () => onTap(index))
        )
      ),
    );
  }
}
