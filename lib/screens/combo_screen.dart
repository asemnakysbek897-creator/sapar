import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/branch.dart';
import '../models/combo.dart';
import '../models/tour_option.dart';
import '../repositories/places_repository.dart';
import '../utils/constants.dart';
import '../utils/formatters.dart';
import '../utils/service_locator.dart';
import '../widgets/appear.dart';
import '../widgets/empty_state.dart';
import '../widgets/place_image.dart';
import '../utils/l10n.dart';
import '../l10n/content_tr.dart';

/// Экран комбо-тура: маршрут по дням, места, питание и цены из 3 городов.
class ComboScreen extends StatelessWidget {
  final String comboId;

  const ComboScreen({super.key, required this.comboId});

  @override
  Widget build(BuildContext context) {
    final combo = Combo.byId(comboId);
    if (combo == null) {
      return Scaffold(appBar: AppBar(), body: EmptyState(icon: Icons.map, title: context.l10n.tourNotFound, message: ''));
    }
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final places = sl<PlacesRepository>();
    final cover = places.byId(combo.days.first.placeIds.first);
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 260,
            pinned: true,
            foregroundColor: Colors.white,
            flexibleSpace: FlexibleSpaceBar(
              title: Text('${combo.emoji} ${tr(context, combo.title)}', style: const TextStyle(fontWeight: FontWeight.w800)),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  if (cover != null) PlaceImage(place: cover),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.black38, Colors.transparent, Colors.black54],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
            sliver: SliverList.list(
              children: [
                Text(tr(context, combo.summary), style: theme.textTheme.titleMedium),
                const SizedBox(height: 6),
                Text(context.l10n.comboSubtitle(combo.days.length, combo.placesCount, fromCity(context, combo.hub)),
                    style: TextStyle(color: scheme.outline)),
                const SizedBox(height: 20),
                for (var i = 0; i < combo.days.length; i++)
                  Appear(
                    index: i,
                    child: Card(
                      margin: const EdgeInsets.only(bottom: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(tr(context, combo.days[i].title),
                                style: theme.textTheme.titleMedium
                                    ?.copyWith(fontWeight: FontWeight.w900, color: scheme.primary)),
                            const SizedBox(height: 10),
                            // Фото мест этого дня, нажми — откроется место
                            SizedBox(
                              height: 74,
                              child: ListView(
                                scrollDirection: Axis.horizontal,
                                children: [
                                  for (final id in combo.days[i].placeIds)
                                    if (places.byId(id) case final p?)
                                      Padding(
                                        padding: const EdgeInsets.only(right: 8),
                                        child: GestureDetector(
                                          onTap: () => context.push('${AppRoutes.places}/place/${p.id}', extra: p),
                                          child: ClipRRect(
                                            borderRadius: BorderRadius.circular(14),
                                            child: SizedBox(
                                              width: 110,
                                              child: Stack(
                                                fit: StackFit.expand,
                                                children: [
                                                  PlaceImage(place: p),
                                                  const ColoredBox(color: Colors.black26),
                                                  Padding(
                                                    padding: const EdgeInsets.all(6),
                                                    child: Align(
                                                      alignment: Alignment.bottomLeft,
                                                      child: Text(p.title,
                                                          maxLines: 2,
                                                          style: const TextStyle(
                                                              color: Colors.white,
                                                              fontSize: 12,
                                                              fontWeight: FontWeight.w800)),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 12),
                            for (final line in combo.days[i].plan)
                              Padding(padding: const EdgeInsets.only(bottom: 6), child: Text(tr(context, line))),
                          ],
                        ),
                      ),
                    ),
                  ),
                const SizedBox(height: 8),
                Text(context.l10n.mealsIncludedShort, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
                const SizedBox(height: 8),
                for (final m in TourOption.combo.meals) Text(tr(context, m)),
                const SizedBox(height: 24),
                Text(context.l10n.pricePerPersonTitle, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
                const SizedBox(height: 8),
                for (final b in Branch.values)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(b == combo.hub ? Icons.home_rounded : Icons.train_rounded),
                    title: Text(b == combo.hub ? context.l10n.ifInCity(cityName(context, b)) : capitalize(fromCity(context, b))),
                    subtitle: Text(b == combo.hub ? context.l10n.noTravelToStart : context.l10n.plusTrain),
                    trailing: Text(money(combo.priceFrom(b)), style: const TextStyle(fontWeight: FontWeight.w900)),
                  ),
                Text(context.l10n.comboIncludedNote,
                    style: theme.textTheme.bodySmall?.copyWith(color: scheme.outline)),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          child: FilledButton.icon(
            onPressed: () => context.push('${AppRoutes.places}/combo/${combo.id}/book'),
            icon: const Icon(Icons.event_available),
            label: Text(context.l10n.bookFrom(money(combo.basePrice))),
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(56)),
          ),
        ),
      ),
    );
  }
}
