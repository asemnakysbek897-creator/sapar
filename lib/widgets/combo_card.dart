import 'package:flutter/material.dart';

import '../models/combo.dart';
import '../repositories/places_repository.dart';
import '../utils/formatters.dart';
import '../utils/service_locator.dart';
import 'place_image.dart';
import 'pressable.dart';
import '../utils/l10n.dart';
import '../l10n/content_tr.dart';

/// Карточка комбо-тура в горизонтальном списке.
class ComboCard extends StatelessWidget {
  final Combo combo;
  final VoidCallback onTap;

  const ComboCard({super.key, required this.combo, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final cover = sl<PlacesRepository>().byId(combo.days.first.placeIds.first);
    return Pressable(
      child: SizedBox(
        width: 260,
        child: Card(
          clipBehavior: Clip.antiAlias,
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          child: InkWell(
            onTap: onTap,
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (cover != null) PlaceImage(place: cover),
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.black26, Colors.black87],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(color: Colors.amber, borderRadius: BorderRadius.circular(12)),
                        child: Text(context.l10n.comboBadge(combo.days.length, combo.placesCount),
                            style: const TextStyle(fontWeight: FontWeight.w800, color: Colors.black87)),
                      ),
                      const Spacer(),
                      Text('${combo.emoji} ${tr(context, combo.title)}',
                          style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w900)),
                      Text(fromCity(context, combo.hub), style: const TextStyle(color: Colors.white70)),
                      const SizedBox(height: 4),
                      Text(context.l10n.fromPrice(money(combo.basePrice)),
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
