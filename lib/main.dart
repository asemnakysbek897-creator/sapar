import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'app.dart';
import 'utils/service_locator.dart';

/// Точка входа: подключаем Firebase, готовим зависимости и запускаем приложение.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(); // настройки берутся из android/app/google-services.json
  await setupDependencies();
  runApp(const SaparApp());
}
