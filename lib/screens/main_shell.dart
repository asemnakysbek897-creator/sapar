import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../utils/l10n.dart';

/// Главный экран с нижним меню из 4 вкладок.
/// navigationShell сам хранит состояние каждой вкладки.
class MainShell extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const MainShell({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        // Повторное нажатие на активную вкладку возвращает её в начало
        onDestinationSelected: (i) =>
            navigationShell.goBranch(i, initialLocation: i == navigationShell.currentIndex),
        destinations: [
          NavigationDestination(
              icon: const Icon(Icons.explore_outlined), selectedIcon: const Icon(Icons.explore), label: context.l10n.tabPlaces),
          NavigationDestination(
              icon: const Icon(Icons.luggage_outlined), selectedIcon: const Icon(Icons.luggage), label: context.l10n.tabTrips),
          NavigationDestination(
              icon: const Icon(Icons.favorite_border), selectedIcon: const Icon(Icons.favorite), label: context.l10n.tabFavorites),
          NavigationDestination(
              icon: const Icon(Icons.person_outline), selectedIcon: const Icon(Icons.person), label: context.l10n.tabProfile),
        ],
      ),
    );
  }
}
