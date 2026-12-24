import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../bloc/auth/auth_cubit.dart';
import '../bloc/auth/auth_state.dart';
import '../models/booking.dart';
import '../models/combo.dart';
import '../screens/combo_booking_screen.dart';
import '../screens/combo_screen.dart';
import '../models/place.dart';
import '../repositories/places_repository.dart';
import '../screens/booking_screen.dart';
import '../screens/payment_screen.dart';
import '../screens/favorites_screen.dart';
import '../screens/login_screen.dart';
import '../screens/main_shell.dart';
import '../screens/onboarding_screen.dart';
import '../screens/place_details_screen.dart';
import '../screens/places_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/register_screen.dart';
import '../screens/splash_screen.dart';
import '../screens/trips_screen.dart';
import '../screens/ai_guide_screen.dart';
import 'constants.dart';
import 'router_refresh.dart';
import 'service_locator.dart';

/// Вся навигация приложения.
///
/// redirect — «охранник»: без входа пускает только на заставку, онбординг,
/// вход и регистрацию; после входа сразу отправляет в приложение.
/// StatefulShellRoute.indexedStack сохраняет состояние 4 вкладок.
GoRouter createRouter(AuthCubit auth) {
  const openRoutes = {AppRoutes.splash, AppRoutes.onboarding};
  const authRoutes = {AppRoutes.login, AppRoutes.register};

  return GoRouter(
    initialLocation: AppRoutes.splash,
    refreshListenable: RouterRefresh(auth.stream),
    redirect: (context, state) {
      final location = state.matchedLocation;
      if (openRoutes.contains(location)) return null;
      final status = auth.state.status;
      if (status == AuthStatus.unknown) return null;
      final loggedIn = status == AuthStatus.authenticated;
      if (!loggedIn && !authRoutes.contains(location)) return AppRoutes.login;
      if (loggedIn && authRoutes.contains(location)) return AppRoutes.places;
      return null;
    },
    routes: [
      GoRoute(path: AppRoutes.splash, builder: (context, state) => const SplashScreen()),
      GoRoute(
        path: AppRoutes.onboarding,
        pageBuilder: (context, state) => _fadePage(state, const OnboardingScreen()),
      ),
      GoRoute(
        path: AppRoutes.login,
        pageBuilder: (context, state) => _fadePage(state, const LoginScreen()),
      ),
      GoRoute(
        path: AppRoutes.register,
        pageBuilder: (context, state) => _slidePage(state, const RegisterScreen()),
      ),
      StatefulShellRoute.indexedStack(
        pageBuilder: (context, state, shell) => _fadePage(state, MainShell(navigationShell: shell)),
        branches: [
          // Вкладка «Места» + вложенный экран одного места
          StatefulShellBranch(routes: [
            GoRoute(
              path: AppRoutes.places,
              builder: (context, state) => const PlacesScreen(),
              routes: [
                // AI-гид
                GoRoute(path: 'ai', builder: (context, state) => const AiGuideScreen()),
                // Комбо-тур, его бронирование и оплата
                GoRoute(
                  path: 'combo/:id',
                  builder: (context, state) => ComboScreen(comboId: state.pathParameters['id']!),
                  routes: [
                    GoRoute(
                      path: 'book',
                      builder: (context, state) =>
                          ComboBookingScreen(combo: Combo.byId(state.pathParameters['id']!)!),
                    ),
                    GoRoute(
                      path: 'pay',
                      builder: (context, state) =>
                          PaymentScreen(draft: state.extra is Booking ? state.extra as Booking : null),
                    ),
                  ],
                ),
                GoRoute(
                  path: 'place/:id',
                  builder: (context, state) => PlaceDetailsScreen(
                    placeId: state.pathParameters['id']!,
                    initial: state.extra is Place ? state.extra as Place : null,
                  ),
                  routes: [
                    // Бронирование и оплата места
                    GoRoute(
                      path: 'book',
                      builder: (context, state) => BookingScreen(
                        place: state.extra is Place
                            ? state.extra as Place
                            : sl<PlacesRepository>().byId(state.pathParameters['id']!)!,
                      ),
                    ),
                    GoRoute(
                      path: 'pay',
                      builder: (context, state) =>
                          PaymentScreen(draft: state.extra is Booking ? state.extra as Booking : null),
                    ),
                  ],
                ),
              ],
            ),
          ]),
          _branch(AppRoutes.trips, const TripsScreen()),
          _branch(AppRoutes.favorites, const FavoritesScreen()),
          _branch(AppRoutes.profile, const ProfileScreen()),
        ],
      ),
    ],
  );
}

StatefulShellBranch _branch(String path, Widget screen) => StatefulShellBranch(
      routes: [GoRoute(path: path, builder: (context, state) => screen)],
    );

/// Плавное появление экрана.
CustomTransitionPage<void> _fadePage(GoRouterState state, Widget child) => CustomTransitionPage<void>(
      key: state.pageKey,
      child: child,
      transitionDuration: const Duration(milliseconds: 450),
      transitionsBuilder: (context, animation, secondaryAnimation, child) => FadeTransition(
        opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
        child: child,
      ),
    );

/// Экран выезжает справа (для регистрации).
CustomTransitionPage<void> _slidePage(GoRouterState state, Widget child) => CustomTransitionPage<void>(
      key: state.pageKey,
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) => SlideTransition(
        position: Tween(begin: const Offset(1, 0), end: Offset.zero)
            .animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic)),
        child: child,
      ),
    );
