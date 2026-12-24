import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../bloc/places/places_cubit.dart';
import '../bloc/places/places_state.dart';
import '../models/place.dart';
import '../utils/app_theme.dart';
import '../utils/constants.dart';
import '../utils/service_locator.dart';
import '../models/combo.dart';
import '../widgets/appear.dart';
import '../widgets/combo_card.dart';
import '../widgets/empty_state.dart';
import '../widgets/place_card.dart';
import '../widgets/popular_carousel.dart';
import '../widgets/pressable.dart';
import '../widgets/skeleton_card.dart';
import '../utils/l10n.dart';

/// Вкладка «Места»: шапка с поиском, категории и список мест из API.
class PlacesScreen extends StatelessWidget {
  const PlacesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: sl<PlacesCubit>()..load(lang: context.lang),
      child: const _PlacesView(),
    );
  }
}

const _popular = {'charyn', 'kolsai', 'baiterek', 'yasawi', 'bozjyra'};

void _open(BuildContext context, Place place) =>
    context.go('${AppRoutes.places}/place/${place.id}', extra: place);

class _PlacesView extends StatelessWidget {
  const _PlacesView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Кнопка AI-гида поверх списка мест
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'ai',
        onPressed: () => context.push('${AppRoutes.places}/ai'),
        icon: const Text('🧭', style: TextStyle(fontSize: 20)),
        label: Text(context.l10n.aiButton),
      ),
      // BlocConsumer = BlocBuilder (рисует список) + BlocListener (SnackBar при ошибке)
      body: BlocConsumer<PlacesCubit, PlacesState>(
        listenWhen: (prev, next) => next.error != null && prev.error != next.error,
        listener: (context, state) => ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l10n.noPhotosError(state.error!)),
            duration: const Duration(seconds: 6),
            // Повтор запроса к API Википедии
            action: SnackBarAction(
              label: context.l10n.retry,
              onPressed: () => context.read<PlacesCubit>().load(force: true),
            ),
          ),
        ),
        builder: (context, state) {
          final places = state.visible;
          return RefreshIndicator(
            onRefresh: () => context.read<PlacesCubit>().load(force: true),
            child: CustomScrollView(
              slivers: [
                const SliverToBoxAdapter(child: _Header()),
                // «Популярное» показываем, когда нет поиска и выбраны «Все»
                if (state.status != PlacesStatus.loading && state.category == null && state.query.isEmpty) ...[
                  SliverToBoxAdapter(child: _SectionTitle(context.l10n.popular)),
                  SliverToBoxAdapter(
                    child: PopularCarousel(
                      places: state.all.where((p) => _popular.contains(p.id)).toList(),
                      onTap: (p) => _open(context, p),
                    ),
                  ),
                ],
                // Комбо-туры: несколько мест за несколько дней
                if (state.status != PlacesStatus.loading && state.category == null && state.query.isEmpty) ...[
                  SliverToBoxAdapter(child: _SectionTitle(context.l10n.combos)),
                  SliverToBoxAdapter(
                    child: SizedBox(
                      height: 210,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: Combo.all.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 4),
                        itemBuilder: (context, i) => ComboCard(
                          combo: Combo.all[i],
                          onTap: () => context.go('${AppRoutes.places}/combo/${Combo.all[i].id}'),
                        ),
                      ),
                    ),
                  ),
                ],
                SliverToBoxAdapter(child: _Categories(selected: state.category)),
                if (state.status != PlacesStatus.loading)
                  SliverToBoxAdapter(child: _SectionTitle(context.l10n.allPlaces(places.length))),
                if (state.status == PlacesStatus.loading)
                  SliverPadding(
                    padding: const EdgeInsets.all(16),
                    sliver: SliverList.builder(itemCount: 3, itemBuilder: (_, __) => const SkeletonCard()),
                  )
                else if (places.isEmpty)
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: EmptyState(
                      icon: Icons.search_off_rounded,
                      title: context.l10n.nothingFound,
                      message: context.l10n.nothingFoundHint,
                    ),
                  )
                else
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                    sliver: SliverList.builder(
                      itemCount: places.length,
                      itemBuilder: (context, i) => Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: Appear(
                          // ключ с категорией: при смене фильтра карточки всплывают заново
                          key: ValueKey('${state.category}-${state.query}-${places[i].id}'),
                          index: i,
                          child: Pressable(
                            child: PlaceCard(
                              place: places[i],
                              rating: state.ratings[places[i].id],
                              onTap: () => _open(context, places[i]),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// Шапка с приветствием и поиском.
/// Явная анимация: AnimationController бесконечно покачивает горы и солнце.
class _Header extends StatefulWidget {
  const _Header();

  @override
  State<_Header> createState() => _HeaderState();
}

class _HeaderState extends State<_Header> with SingleTickerProviderStateMixin {
  late final AnimationController _float =
      AnimationController(vsync: this, duration: const Duration(seconds: 4))..repeat(reverse: true);

  @override
  void dispose() {
    _float.dispose();
    super.dispose();
  }

  /// Приветствие по времени суток (в ru и kk — по-казахски).
  String get _greeting {
    final hour = DateTime.now().hour;
    if (hour < 12) return context.l10n.goodMorning;
    if (hour < 18) return context.l10n.goodDay;
    return context.l10n.goodEvening;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.sky, AppColors.skyDark],
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
      ),
      child: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            Positioned.fill(
             child: AnimatedBuilder(
              animation: _float,
              builder: (context, child) {
                final t = Curves.easeInOut.transform(_float.value);
                return Stack(
                  children: [
                    Positioned(
                      right: 24 + 10 * t,
                      top: 10 + 8 * t,
                      child: const Icon(Icons.wb_sunny_rounded, size: 46, color: AppColors.gold),
                    ),
                    Positioned(
                      right: -16 - 12 * t,
                      top: 34,
                      child: const Icon(Icons.landscape_rounded, size: 150, color: Colors.white24),
                    ),
                  ],
                );
              },
            )),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(_greeting, style: const TextStyle(color: Colors.white70, fontSize: 16)),
                  const SizedBox(height: 4),
                  Text(
                    context.l10n.whereToGo,
                    style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w900, height: 1.1),
                  ),
                  const SizedBox(height: 18),
                  TextField(
                    onChanged: context.read<PlacesCubit>().search,
                    textInputAction: TextInputAction.search,
                    decoration: InputDecoration(
                      hintText: context.l10n.searchHint,
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: EdgeInsets.zero,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(18),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;

  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 8),
        child: Text(text, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
      );
}

/// Ряд категорий: «Все», «Природа», «История», «Города».
class _Categories extends StatelessWidget {
  final PlaceCategory? selected;

  const _Categories({required this.selected});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PlacesCubit>();
    return SizedBox(
      height: 64,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(context.l10n.all),
              selected: selected == null,
              onSelected: (_) => cubit.selectCategory(null),
            ),
          ),
          for (final category in PlaceCategory.values)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                label: Text('${category.emoji} ${categoryLabel(context, category)}'),
                selected: selected == category,
                onSelected: (_) => cubit.selectCategory(category),
              ),
            ),
        ],
      ),
    );
  }
}
