import 'package:flutter/material.dart';

import '../utils/app_theme.dart';
import 'sapar_logo.dart';

/// Шапка экранов входа и регистрации: голубая «гора» с логотипом.
class AuthHeader extends StatelessWidget {
  final String title;
  final String subtitle;

  const AuthHeader({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: _MountainClipper(),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.fromLTRB(24, MediaQuery.paddingOf(context).top + 24, 24, 70),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.sky, AppColors.skyDark],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          children: [
            Hero(
              tag: 'sapar-logo',
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                child: const SaparLogo(size: 84),
              ),
            ),
            const SizedBox(height: 16),
            Text(title,
                style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w900)),
            const SizedBox(height: 4),
            Text(subtitle,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white, fontSize: 15)),
          ],
        ),
      ),
    );
  }
}

/// Нижний край шапки в форме горного хребта.
class _MountainClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final h = size.height, w = size.width;
    return Path()
      ..lineTo(0, h - 30)
      ..lineTo(w * 0.22, h - 58)
      ..lineTo(w * 0.40, h - 22)
      ..lineTo(w * 0.62, h - 64)
      ..lineTo(w * 0.82, h - 26)
      ..lineTo(w, h - 48)
      ..lineTo(w, 0)
      ..close();
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
