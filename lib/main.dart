import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'app.dart';
import 'services/push_service.dart';
import 'utils/service_locator.dart';

/// Точка входа: подключаем Firebase, готовим зависимости и запускаем приложение.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(); // настройки берутся из android/app/google-services.json
  // App Check защищает AI-гида (Gemini) от чужих запросов.
  // На эмуляторе — debug-провайдер (токен регистрируется в консоли), в APK — Play Integrity.
  await FirebaseAppCheck.instance.activate(
    providerAndroid: kDebugMode ? const AndroidDebugProvider() : const AndroidPlayIntegrityProvider(),
  );
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
  await setupDependencies();
  runApp(const SaparApp());
  sl<PushService>().init(); // не ждём: разрешение спросим уже на экране
}
