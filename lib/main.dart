import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

// Точка входа: сначала подключаем Firebase, потом запускаем приложение.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const SaparApp());
}

class SaparApp extends StatelessWidget {
  const SaparApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Сапар',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: const Color(0xFF00AFCA), useMaterial3: true),
      home: const Scaffold(
        body: Center(
          child: Text(
            'Сапар\nFirebase подключён ✅',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
