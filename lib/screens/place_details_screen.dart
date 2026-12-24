import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/branch.dart';
import '../models/place.dart';
import '../models/tour_option.dart';
import '../utils/formatters.dart';
import '../repositories/places_repository.dart';
import '../utils/constants.dart';
import '../utils/service_locator.dart';
import '../widgets/appear.dart';
import '../widgets/empty_state.dart';
import '../widgets/favorite_button.dart';
import '../widgets/place_image.dart';
import '../widgets/reviews_section.dart';
import '../utils/l10n.dart';
import '../l10n/content_tr.dart';

/// Экран одного места: большое фото (Hero), регион, категория и описание.
class PlaceDetailsScreen extends StatelessWidget {
  final String placeId;
  final Place? initial;

  const PlaceDetailsScreen({super.key, required this.placeId, this.initial});

  @override
  Widget build(BuildContext context) {
    // Сначала свежая версия из репозитория: после смены языка там новое название и описание
    final place = sl<PlacesRepository>().byId(placeId) ?? initial;
    if (place == null) {
      return Scaffold(
        appBar: AppBar(),
        body: EmptyState(icon: Icons.help_outline, title: context.l10n.placeNotFound, message: context.l10n.backToList),
      );
    }
    final theme = Theme.of(context);
    return Scaffold(
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          child: FilledButton.icon(
            onPressed: () => context.push('${AppRoutes.places}/place/${place.id}/book', extra: place),
            icon: const Icon(Icons.event_available),
            label: Text(context.l10n.bookTrip),
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(56)),
          ),
        ),
      ),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 320,
            pinned: true,
            stretch: true,
            foregroundColor: Colors.white,
            actions: [
              Padding(padding: const EdgeInsets.only(right: 8), child: FavoriteButton(placeId: place.id)),
            ],
            flexibleSpace: FlexibleSpaceBar(
              title: Text(place.title, style: const TextStyle(fontWeight: FontWeight.w800)),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Hero(tag: 'place-${place.id}', child: PlaceImage(place: place)),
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
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
              child: Appear(
                index: 1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(child: _InfoTile(icon: Icons.place, title: context.l10n.region, value: regionName(context, place.region))),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _InfoTile(
                            icon: Icons.category,
                            title: context.l10n.category,
                            value: '${place.category.emoji} ${categoryLabel(context, place.category)}',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Text(context.l10n.aboutPlace, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
                    const SizedBox(height: 10),
                    if (context.lang != 'ru' && place.extractLang == 'ru')
                      Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Text('🌐 ${context.l10n.descriptionInRussian}',
                            style: TextStyle(color: theme.colorScheme.outline, fontStyle: FontStyle.italic)),
                      ),
                    Text(place.description, style: theme.textTheme.bodyLarge?.copyWith(height: 1.5)),
                    const SizedBox(height: 16),
                    if (place.extract != null)
                      Text(context.l10n.wikiSource,
                          style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.outline)),
                    const SizedBox(height: 28),
                    Text(context.l10n.toursAndPrices, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
                    const SizedBox(height: 4),
                    Text(context.l10n.pricesNote(cityName(context, Branch.nearest(place))),
                        style: TextStyle(color: theme.colorScheme.outline)),
                    const SizedBox(height: 10),
                    for (final t in TourOption.single.where((t) => t.fits(Branch.nearest(place).hoursTo(place))))
                      Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          leading: Text(t.emoji, style: const TextStyle(fontSize: 28)),
                          title: Text(tourTitle(context, t), style: const TextStyle(fontWeight: FontWeight.w700)),
                          subtitle: Text(t.meals.map((m) => tr(context, m)).join('\n')),
                          trailing: Text('${money(t.priceFor(Branch.nearest(place).hoursTo(place)))}\n${context.l10n.perPerson}',
                              textAlign: TextAlign.end, style: const TextStyle(fontWeight: FontWeight.w800)),
                        ),
                      ),
                    const SizedBox(height: 28),
                    ReviewsSection(placeId: place.id),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _InfoTile({required this.icon, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: scheme.primaryContainer, borderRadius: BorderRadius.circular(18)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: scheme.onPrimaryContainer),
          const SizedBox(height: 6),
          Text(title, style: TextStyle(color: scheme.onPrimaryContainer, fontSize: 12)),
          Text(value, style: TextStyle(color: scheme.onPrimaryContainer, fontWeight: FontWeight.w800)),
        ],
      ),
    );
  }
}
