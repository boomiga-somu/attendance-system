
import 'package:flutter/material.dart';
import '../core/app_colors.dart';

/// Clean Vector Logo for EDU-VITA
/// Person with checkmark on open book
class AppLogo extends StatelessWidget {
  final double size;
  final Color color;

  const AppLogo({
    super.key,
    this.size = 100,
    this.color = AppColors.yellow,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Open Book (Base)
          Positioned(
            bottom: 0,
            child: Icon(
              Icons.menu_book_rounded,
              size: size * 0.8,
              color: color,
            ),
          ),
          // Person (Top Center)
          Positioned(
            top: size * 0.05,
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.deepBlue, // Outline to separate
                  width: size * 0.04,
                ),
                color: AppColors.deepBlue, // Background behind head
              ),
              child: Icon(
                Icons.person_rounded,
                size: size * 0.5,
                color: color,
              ),
            ),
          ),
          // Checkmark (Overlay)
          Positioned(
            bottom: size * 0.15,
            right: size * 0.15,
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.deepBlue, // Outline
              ),
              child: Icon(
                Icons.check_circle_rounded,
                size: size * 0.35,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
