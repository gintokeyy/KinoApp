import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

class NavItem {
  final IconData icon;
  final String label;
  const NavItem({
    required this.icon,
    required this.label,
  });
}

class NavbarItem extends StatelessWidget{
  final NavItem item;
  final bool isActive;
  final VoidCallback onTap;

  const NavbarItem({required this.item, required this.isActive, required this.onTap});

  @override 
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 64, 
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: isActive 
                  ? AppColors.primaryBlue.withValues(alpha: 0.15)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                item.icon,
                size: 22,
                color: isActive 
                  ? AppColors.primaryBlue
                  : AppColors.textMuted,
              ),
            ),
            const SizedBox(height: 2,),
            AnimatedDefaultTextStyle(
              style: TextStyle(
                fontSize: 10,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                color: isActive ? AppColors.primaryBlue : AppColors.textMuted
              ), 
              duration: const Duration(milliseconds: 200),
              child: Text(item.label), 
            )
          ],
        ),
      ),
    );
  }
}
