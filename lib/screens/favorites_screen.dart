import 'package:flutter/material.dart';

import '../widgets/empty_state.dart';

/// Вкладка «Избранное».
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Избранное')),
      body: const EmptyState(
        icon: Icons.favorite_rounded,
        title: 'Избранное пусто',
        message: 'Нажмите на сердечко у места, чтобы сохранить его',
      ),
    );
  }
}
