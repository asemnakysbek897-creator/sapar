import 'package:flutter/material.dart';

import '../models/place.dart';
import 'place_image.dart';
import 'pressable.dart';
import '../utils/l10n.dart';

/// «Популярное»: листаем карточки пальцем.
/// Карточка в центре крупная и яркая, соседние — меньше и бледнее.
class PopularCarousel extends StatefulWidget {
  final List<Place> places;
  final void Function(Place place) onTap;

  const PopularCarousel({super.key, required this.places, required this.onTap});

  @override
  State<PopularCarousel> createState() => _PopularCarouselState();
}

class _PopularCarouselState extends State<PopularCarousel> {
  final _controller = PageController(viewportFraction: 0.78);
  int _current = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      children: [
        SizedBox(
          height: 230,
          child: PageView.builder(
            controller: _controller,
            itemCount: widget.places.length,
            onPageChanged: (i) => setState(() => _current = i),
            itemBuilder: (context, i) => AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                // Насколько карточка далеко от центра: 0 — в центре, 1 — соседняя
                final page = _controller.hasClients && _controller.position.haveDimensions
                    ? _controller.page ?? 0
                    : 0.0;
                final distance = (page - i).abs().clamp(0.0, 1.0);
                return Transform.scale(
                  scale: 1 - distance * 0.12,
                  child: Opacity(opacity: 1 - distance * 0.4, child: child),
                );
              },
              child: Pressable(child: _PopularCard(place: widget.places[i], onTap: () => widget.onTap(widget.places[i]))),
            ),
          ),
        ),
        const SizedBox(height: 10),
        // Точки-индикатор: активная вытягивается в «таблетку»
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (var i = 0; i < widget.places.length; i++)
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOut,
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: i == _current ? 22 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: i == _current ? scheme.primary : scheme.outlineVariant,
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _PopularCard extends StatelessWidget {
  final Place place;
  final VoidCallback onTap;

  const _PopularCard({required this.place, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Card(
        clipBehavior: Clip.antiAlias,
        elevation: 6,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        child: InkWell(
          onTap: onTap,
          child: Stack(
            fit: StackFit.expand,
            children: [
              PlaceImage(place: place),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Colors.black87],
                    stops: [0.4, 1],
                  ),
                ),
              ),
              Positioned(
                left: 18,
                right: 18,
                bottom: 16,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(context.l10n.popularBadge, style: TextStyle(color: Colors.amber.shade300, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 4),
                    Text(place.title,
                        maxLines: 2,
                        style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900)),
                    Text(regionName(context, place.region), style: const TextStyle(color: Colors.white70)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
