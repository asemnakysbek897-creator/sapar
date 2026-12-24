import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../bloc/settings/settings_cubit.dart';
import '../utils/app_theme.dart';
import '../utils/constants.dart';
import '../widgets/sapar_logo.dart';
import '../utils/l10n.dart';

/// Заставка: логотип «пружинит», затем появляется название.
/// После анимации решаем, куда идти: в онбординг (первый запуск) или сразу в приложение.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _controller =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 1400));
  late final Animation<double> _scale =
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut);
  late final Animation<double> _fade =
      CurvedAnimation(parent: _controller, curve: const Interval(0.45, 1, curve: Curves.easeIn));

  @override
  void initState() {
    super.initState();
    _controller.forward().whenComplete(_goNext);
  }

  Future<void> _goNext() async {
    await Future.delayed(const Duration(milliseconds: 350));
    if (!mounted) return;
    final seen = context.read<SettingsCubit>().state.onboardingSeen;
    context.go(seen ? AppRoutes.places : AppRoutes.onboarding);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.sky, AppColors.skyDark],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ScaleTransition(
              scale: _scale,
              child: Hero(
                tag: 'sapar-logo',
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                  child: const SaparLogo(size: 140),
                ),
              ),
            ),
            const SizedBox(height: 24),
            FadeTransition(
              opacity: _fade,
              child: Column(
                children: [
                  Text(context.l10n.appTitle,
                      style: const TextStyle(color: Colors.white, fontSize: 42, fontWeight: FontWeight.w900)),
                  const SizedBox(height: 6),
                  Text(context.l10n.splashSubtitle,
                      style: const TextStyle(color: AppColors.gold, fontSize: 16, fontWeight: FontWeight.w600)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
