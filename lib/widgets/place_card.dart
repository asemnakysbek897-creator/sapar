import 'package:flutter/material.dart';

import '../models/branch.dart';
import '../models/place.dart';
import '../utils/formatters.dart';
import '../services/review_service.dart';
import 'rating_stars.dart';
import 'favorite_button.dart';
import 'place_image.dart';
import '../utils/l10n.dart';

/// Карточка места в списке: фото, название, регион и короткое описание.
class PlaceCard extends StatelessWidget {
  final Place place;
  final PlaceRating? rating;
  final VoidCallback onTap;

  const PlaceCard({super.key, required this.place, required this.onTap, this.rating});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                // Hero: эта же картинка «перелетит» на экран места
                Hero(tag: 'place-${place.id}', child: PlaceImage(place: place, height: 190)),
                const Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Colors.black54],
                        stops: [0.45, 1],
                      ),
                    ),
                  ),
                ),
                Positioned(right: 8, top: 8, child: FavoriteButton(placeId: place.id)),
                Positioned(
                  left: 12,
                  top: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.9),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text('${place.category.emoji} ${categoryLabel(context, place.category)}',
                        style: const TextStyle(fontWeight: FontWeight.w700, color: Colors.black87)),
                  ),
                ),
                Positioned(
                  left: 16,
                  right: 16,
                  bottom: 12,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(place.title,
                          style: theme.textTheme.titleLarge
                              ?.copyWith(color: Colors.white, fontWeight: FontWeight.w800)),
                      Row(
                        children: [
                          const Icon(Icons.place, size: 16, color: Colors.white70),
                          const SizedBox(width: 4),
                          Text(regionName(context, place.region), style: const TextStyle(color: Colors.white70)),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(child: RatingRow(rating: rating)),
                      Text(context.l10n.fromPrice(money(Branch.minPrice(place))),
                          style: TextStyle(fontWeight: FontWeight.w900, color: theme.colorScheme.primary)),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(place.short, maxLines: 2, overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
