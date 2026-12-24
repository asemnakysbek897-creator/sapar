import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

/// Обработчик уведомлений, когда приложение закрыто или свёрнуто.
/// Должен быть функцией верхнего уровня (не внутри класса).
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  debugPrint('Push в фоне: ${message.notification?.title}');
}

/// Push-уведомления через Firebase Cloud Messaging (FCM).
///
/// * просит разрешение (Android 13+ спрашивает пользователя);
/// * подписывает на тему [newsTopic] — рассылка всем из Firebase Console;
/// * сохраняет токен устройства в users/{uid} — можно отправить пуш одному человеку.
class PushService {
  static const newsTopic = 'sapar_news';

  final FirebaseMessaging _messaging;
  final FirebaseFirestore _db;
  final FirebaseAuth _auth;

  PushService(this._messaging, this._db, this._auth);

  String? _token;
  bool _enabled = false;
  StreamSubscription<User?>? _authSub;

  /// Токен этого телефона (для «Отправить тестовое сообщение» в Firebase Console).
  String? get token => _token;
  bool get enabled => _enabled;

  /// Уведомление пришло, когда приложение открыто.
  Stream<RemoteMessage> get onForeground => FirebaseMessaging.onMessage;

  /// Пользователь нажал на уведомление, когда приложение было свёрнуто.
  Stream<RemoteMessage> get onOpened => FirebaseMessaging.onMessageOpenedApp;

  /// Уведомление, которым приложение открыли «с нуля».
  Future<RemoteMessage?> initialMessage() => _messaging.getInitialMessage();

  Future<void> init() async {
    try {
      final settings = await _messaging.requestPermission(alert: true, badge: true, sound: true);
      _enabled = settings.authorizationStatus == AuthorizationStatus.authorized ||
          settings.authorizationStatus == AuthorizationStatus.provisional;
      if (!_enabled) return;

      await _messaging.subscribeToTopic(newsTopic);
      _token = await _messaging.getToken();
      debugPrint('FCM токен: $_token');

      _messaging.onTokenRefresh.listen((t) {
        _token = t;
        _saveToken();
      });
      // Сохраняем токен при каждом входе в аккаунт
      _authSub ??= _auth.authStateChanges().listen((_) => _saveToken());
    } catch (e) {
      // На эмуляторе без Google Play пуши не работают — приложение не должно падать
      debugPrint('Push недоступны: $e');
      _enabled = false;
    }
  }

  Future<void> _saveToken() async {
    final uid = _auth.currentUser?.uid;
    if (uid == null || _token == null) return;
    try {
      await _db.collection('users').doc(uid).set({
        'fcmToken': _token,
        'tokenUpdatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    } catch (e) {
      debugPrint('Токен не сохранён: $e');
    }
  }
}
