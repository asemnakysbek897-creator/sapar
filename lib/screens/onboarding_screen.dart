import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../bloc/settings/settings_cubit.dart';
import '../utils/app_theme.dart';
import '../utils/constants.dart';
import '../widgets/page_indicator.dart';
import '../utils/l10n.dart';

/// Слайд онбординга.
class _Slide {
  final IconData icon;
  final Color color;
  final String title;
  final String text;

  const _Slide(this.icon, this.color, this.title, this.text);
}

/// Слайды на языке приложения.
List<_Slide> _slidesOf(BuildContext context) => [
      _Slide(Icons.terrain_rounded, AppColors.sky, context.l10n.onb1Title, context.l10n.onb1Text),
      _Slide(Icons.star_rounded, AppColors.gold, context.l10n.onb2Title, context.l10n.onb2Text),
      _Slide(Icons.luggage_rounded, AppColors.skyDark, context.l10n.onb3Title, context.l10n.onb3Text),
    ];

const _slideCount = 3;

/// Онбординг: 3 слайда при первом запуске. После «Начать» больше не показывается.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _pageController = PageController();
  int _page = 0;

  bool get _isLast => _page == _slideCount - 1;

  Future<void> _finish() async {
    await context.read<SettingsCubit>().completeOnboarding();
    if (mounted) context.go(AppRoutes.places);
  }

  void _next() {
    if (_isLast) {
      _finish();
    } else {
      _pageController.nextPage(
          duration: const Duration(milliseconds: 400), curve: Curves.easeOutCubic);
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(onPressed: _finish, child: Text(context.l10n.skip)),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _slideCount,
                onPageChanged: (i) => setState(() => _page = i),
                itemBuilder: (context, i) => _SlideView(slide: _slidesOf(context)[i]),
              ),
            ),
            PageIndicator(count: _slideCount, current: _page),
            Padding(
              padding: const EdgeInsets.all(24),
              child: FilledButton(
                onPressed: _next,
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  child: Text(_isLast ? context.l10n.start : context.l10n.next, key: ValueKey(_isLast)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SlideView extends StatelessWidget {
  final _Slide slide;

  const _SlideView({required this.slide});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 190,
            height: 190,
            decoration: BoxDecoration(
              color: slide.color.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(slide.icon, size: 96, color: slide.color),
          ),
          const SizedBox(height: 40),
          Text(slide.title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900)),
          const SizedBox(height: 14),
          Text(slide.text,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge),
        ],
      ),
    );
  }
}
