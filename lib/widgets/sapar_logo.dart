import 'package:flutter/material.dart';

import '../utils/app_theme.dart';

/// Логотип: золотое солнце над голубыми горами.
class SaparLogo extends StatelessWidget {
  final double size;

  const SaparLogo({super.key, this.size = 120});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [AppColors.sky, AppColors.skyDark],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          Positioned(
            top: size * 0.18,
            child: Icon(Icons.wb_sunny_rounded, color: AppColors.gold, size: size * 0.34),
          ),
          Positioned(
            bottom: size * 0.14,
            child: Icon(Icons.landscape_rounded, color: Colors.white, size: size * 0.5),
          ),
        ],
      ),
    );
  }
}
