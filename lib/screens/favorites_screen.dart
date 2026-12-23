import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../bloc/favorites/favorites_cubit.dart';
import '../models/branch.dart';
import '../models/place.dart';
import '../repositories/places_repository.dart';
import '../utils/constants.dart';
import '../utils/formatters.dart';
import '../utils/service_locator.dart';
import '../widgets/appear.dart';
import '../widgets/empty_state.dart';
import '../widgets/place_image.dart';

/// Вкладка «Избранное»: места, которые пользователь хочет посетить.
/// Свайп влево — убрать, нажатие — открыть место.
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = sl<FavoritesCubit>();
    final places = sl<PlacesRepository>();
    return Scaffold(
      appBar: AppBar(title: const Text('Хочу посетить')),
      body: BlocBuilder<FavoritesCubit, FavoritesState>(
        bloc: cubit,
        builder: (context, state) {
          if (state.loading) return const Center(child: CircularProgressIndicator());
          final list = [for (final id in state.ids) if (places.byId(id) case final p?) p];
          if (list.isEmpty) {
            return EmptyState(
              icon: Icons.favorite_rounded,
              title: 'Пока пусто',
              message: 'Нажмите на сердечко у места, и оно появится здесь',
              actionLabel: 'Смотреть места',
              onAction: () => context.go(AppRoutes.places),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: list.length + 1,
            itemBuilder: (context, i) {
              if (i == 0) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Text('${list.length} ${_placesWord(list.length)} в планах · свайп влево — убрать',
                      style: TextStyle(color: Theme.of(context).colorScheme.outline)),
                );
              }
              final p = list[i - 1];
              return Appear(
                key: ValueKey(p.id),
                index: i,
                child: Dismissible(
                  key: ValueKey('fav-${p.id}'),
                  direction: DismissDirection.endToStart,
                  onDismissed: (_) => cubit.toggle(p.id),
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 24),
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(color: Colors.redAccent, borderRadius: BorderRadius.circular(20)),
                    child: const Icon(Icons.delete_outline, color: Colors.white),
                  ),
                  child: _FavoriteTile(place: p),
                ),
              );
            },
          );
        },
      ),
    );
  }

  static String _placesWord(int n) {
    if (n % 10 == 1 && n % 100 != 11) return 'место';
    if ([2, 3, 4].contains(n % 10) && ![12, 13, 14].contains(n % 100)) return 'места';
    return 'мест';
  }
}

class _FavoriteTile extends StatelessWidget {
  final Place place;

  const _FavoriteTile({required this.place});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: InkWell(
        onTap: () => context.go('${AppRoutes.places}/place/${place.id}', extra: place),
        child: Row(
          children: [
            SizedBox(width: 110, height: 110, child: PlaceImage(place: place)),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(place.name, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                    Text('${place.category.emoji} ${place.region}', style: TextStyle(color: scheme.outline)),
                    const SizedBox(height: 6),
                    Text('от ${money(Branch.minPrice(place))} · ${Branch.nearest(place).city}',
                        style: TextStyle(color: scheme.primary, fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
            ),
            const Padding(padding: EdgeInsets.only(right: 8), child: Icon(Icons.chevron_right)),
          ],
        ),
      ),
    );
  }
}
