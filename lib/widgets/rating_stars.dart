import 'package:flutter/material.dart';

import '../services/review_service.dart';
import '../utils/l10n.dart';

/// Звёзды из 5, как в магазинах: целые, половинки и пустые.
class RatingStars extends StatelessWidget {
  final double value;
  final double size;

  const RatingStars({super.key, required this.value, this.size = 18});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 1; i <= 5; i++)
          Icon(
            value >= i
                ? Icons.star_rounded
                : (value >= i - 0.5 ? Icons.star_half_rounded : Icons.star_outline_rounded),
            color: Colors.amber,
            size: size,
          ),
      ],
    );
  }
}

/// Строка «★★★★½ 4.6 · 12 оценок» или «Пока нет оценок».
class RatingRow extends StatelessWidget {
  final PlaceRating? rating;

  const RatingRow({super.key, required this.rating});

  static String countLabel(BuildContext context, int n) => context.l10n.ratingsCount(n);

  @override
  Widget build(BuildContext context) {
    final r = rating;
    final outline = Theme.of(context).colorScheme.outline;
    if (r == null || r.count == 0) {
      return Row(children: [
        const RatingStars(value: 0),
        const SizedBox(width: 6),
        Text(context.l10n.noRatings, style: TextStyle(color: outline)),
      ]);
    }
    return Row(children: [
      RatingStars(value: r.average),
      const SizedBox(width: 6),
      Text(r.average.toStringAsFixed(1), style: const TextStyle(fontWeight: FontWeight.w800)),
      Text(' · ${countLabel(context, r.count)}', style: TextStyle(color: outline)),
    ]);
  }
}
