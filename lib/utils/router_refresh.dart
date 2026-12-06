import 'dart:async';

import 'package:flutter/foundation.dart';

/// Связывает поток состояний Cubit с go_router:
/// при каждом новом состоянии роутер заново проверяет redirect.
class RouterRefresh extends ChangeNotifier {
  late final StreamSubscription<dynamic> _subscription;

  RouterRefresh(Stream<dynamic> stream) {
    _subscription = stream.listen((_) => notifyListeners());
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
