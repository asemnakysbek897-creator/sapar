import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

import 'app.dart';
import 'services/push_service.dart';
import 'utils/service_locator.dart';

/// Точка входа: подключаем Firebase, готовим зависимости и запускаем приложение.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(); // настройки берутся из android/app/google-services.json
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
  await setupDependencies();
  runApp(const SaparApp());
  sl<PushService>().init(); // не ждём: разрешение спросим уже на экране
}
