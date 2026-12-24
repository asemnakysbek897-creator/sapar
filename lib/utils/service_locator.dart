import 'package:dio/dio.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../bloc/ai/ai_chat_cubit.dart';
import '../bloc/auth/auth_cubit.dart';
import '../bloc/favorites/favorites_cubit.dart';
import '../bloc/payment/payment_cubit.dart';
import '../bloc/places/places_cubit.dart';
import '../bloc/trips/trips_cubit.dart';
import '../bloc/settings/settings_cubit.dart';
import '../repositories/auth_repository.dart';
import '../repositories/booking_repository.dart';
import '../repositories/places_repository.dart';
import '../repositories/settings_repository.dart';
import '../services/ai_guide_service.dart';
import '../services/auth_service.dart';
import '../services/booking_service.dart';
import '../services/favorites_service.dart';
import '../services/review_service.dart';
import '../services/preferences_service.dart';
import '../services/push_service.dart';
import '../services/wiki_api.dart';
import 'constants.dart';
import 'app_router.dart';

/// Service Locator (get_it) — «склад» объектов приложения.
/// Объект создаётся один раз здесь, а потом берётся в любом месте через sl<Тип>().
final sl = GetIt.instance;

Future<void> setupDependencies() async {
  await sl.reset(); // нужно для тестов, чтобы не регистрировать дважды

  // Сервисы — работа с внешним миром
  final prefs = await SharedPreferences.getInstance();
  sl.registerSingleton<PreferencesService>(PreferencesService(prefs));
  sl.registerLazySingleton<AuthService>(() => AuthService(FirebaseAuth.instance, FirebaseFirestore.instance));

  // Репозитории — посредники между сервисами и логикой
  sl.registerLazySingleton<SettingsRepository>(() => SettingsRepository(sl()));
  sl.registerLazySingleton<AuthRepository>(() => AuthRepository(sl()));

  // Cubit-ы — бизнес-логика и состояния
  sl.registerLazySingleton<SettingsCubit>(() => SettingsCubit(sl())..load());
  sl.registerLazySingleton<AuthCubit>(() => AuthCubit(sl()));

  // Места: Dio делает HTTP-запросы, Retrofit (WikiApi) описывает их
  sl.registerLazySingleton<Dio>(() => Dio(BaseOptions(
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 15),
        headers: {'User-Agent': kUserAgent},
      )));
  sl.registerLazySingleton<WikiApi>(() => WikiApi(sl()));
  sl.registerLazySingleton<PlacesRepository>(() => PlacesRepository(sl(), sl()));
  sl.registerLazySingleton<PlacesCubit>(() => PlacesCubit(sl(), sl()));

  // Бронирования в Firestore. Cubit-ы factory: новый на каждый экран
  sl.registerLazySingleton<BookingService>(
      () => BookingService(FirebaseFirestore.instance, FirebaseAuth.instance));
  sl.registerLazySingleton<BookingRepository>(() => BookingRepository(sl()));
  sl.registerLazySingleton<ReviewService>(
      () => ReviewService(FirebaseFirestore.instance, FirebaseAuth.instance));
  // Избранное: один Cubit на всё приложение
  sl.registerLazySingleton<FavoritesService>(
      () => FavoritesService(FirebaseFirestore.instance, FirebaseAuth.instance));
  sl.registerLazySingleton<FavoritesCubit>(() => FavoritesCubit(sl()));
  sl.registerFactory<TripsCubit>(() => TripsCubit(sl()));
  sl.registerFactory<PaymentCubit>(() => PaymentCubit(sl()));

  // AI-гид (Gemini через Firebase AI Logic)
  sl.registerLazySingleton<AiGuideService>(() => AiGuideService(sl()));
  sl.registerFactory<AiChatCubit>(() => AiChatCubit(sl()));

  // Push-уведомления (Firebase Cloud Messaging)
  sl.registerLazySingleton<PushService>(
      () => PushService(FirebaseMessaging.instance, FirebaseFirestore.instance, FirebaseAuth.instance));

  // Навигация зависит от авторизации
  sl.registerLazySingleton<GoRouter>(() => createRouter(sl()));
}
