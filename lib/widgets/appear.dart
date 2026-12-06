import 'package:flutter/material.dart';

/// Неявная анимация появления: элемент всплывает снизу и проявляется.
/// Чем больше index, тем позже он появляется — получается «лесенка».
class Appear extends StatelessWidget {
  final int index;
  final Widget child;

  const Appear({super.key, required this.index, required this.child});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 350 + (index.clamp(0, 6)) * 90),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) => Opacity(
        opacity: value,
        child: Transform.translate(offset: Offset(0, 30 * (1 - value)), child: child),
      ),
      child: child,
    );
  }
}
