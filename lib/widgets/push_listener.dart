import 'dart:async';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../services/push_service.dart';
import '../utils/l10n.dart';

/// Слушает push-уведомления и показывает их внутри приложения.
/// Если в уведомлении есть data: {placeId: charyn}, по нажатию откроется это место.
class PushListener extends StatefulWidget {
  final PushService push;
  final GoRouter router;
  final GlobalKey<ScaffoldMessengerState> messengerKey;
  final Widget child;

  const PushListener({
    super.key,
    required this.push,
    required this.router,
    required this.messengerKey,
    required this.child,
  });

  @override
  State<PushListener> createState() => _PushListenerState();
}

class _PushListenerState extends State<PushListener> {
  final _subs = <StreamSubscription<RemoteMessage>>[];

  @override
  void initState() {
    super.initState();
    _subs.add(widget.push.onForeground.listen(_showBanner));
    _subs.add(widget.push.onOpened.listen(_open));
    widget.push.initialMessage().then((m) {
      if (m != null) _open(m);
    });
  }

  void _open(RemoteMessage m) {
    final placeId = m.data['placeId'];
    if (placeId is String && placeId.isNotEmpty) {
      widget.router.go('/places/place/$placeId');
    }
  }

  void _showBanner(RemoteMessage m) {
    final messenger = widget.messengerKey.currentState;
    final ctx = widget.messengerKey.currentContext;
    if (messenger == null || ctx == null) return;
    final n = m.notification;
    final hasPlace = (m.data['placeId'] ?? '').toString().isNotEmpty;
    messenger.showSnackBar(SnackBar(
      behavior: SnackBarBehavior.floating,
      duration: const Duration(seconds: 6),
      content: Row(
        children: [
          const Text('🔔', style: TextStyle(fontSize: 26)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(n?.title ?? ctx.l10n.appTitle, style: const TextStyle(fontWeight: FontWeight.w800)),
                if (n?.body != null) Text(n!.body!),
              ],
            ),
          ),
        ],
      ),
      action: hasPlace ? SnackBarAction(label: ctx.l10n.open, onPressed: () => _open(m)) : null,
    ));
  }

  @override
  void dispose() {
    for (final s in _subs) {
      s.cancel();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
