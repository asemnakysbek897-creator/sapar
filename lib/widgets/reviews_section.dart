import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/reviews/reviews_cubit.dart';
import '../services/review_service.dart';
import '../utils/service_locator.dart';
import 'rating_stars.dart';
import '../models/review.dart';
import '../utils/l10n.dart';

/// Блок «Отзывы» на экране места: средняя оценка, список и кнопка «Оставить отзыв».
class ReviewsSection extends StatelessWidget {
  final String placeId;

  const ReviewsSection({super.key, required this.placeId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ReviewsCubit(sl<ReviewService>(), placeId)..start(),
      child: BlocBuilder<ReviewsCubit, ReviewsState>(
        builder: (context, state) {
          final theme = Theme.of(context);
          final cubit = context.read<ReviewsCubit>();
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(context.l10n.reviews, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
                  const SizedBox(width: 10),
                  if (state.reviews.isNotEmpty) ...[
                    const Icon(Icons.star_rounded, color: Colors.amber),
                    Text(' ${state.average.toStringAsFixed(1)} · ${state.reviews.length}',
                        style: const TextStyle(fontWeight: FontWeight.w700)),
                  ],
                  const Spacer(),
                  TextButton.icon(
                    onPressed: () => _write(context, cubit),
                    icon: const Icon(Icons.rate_review_outlined),
                    label: Text(context.l10n.leaveReview),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              if (state.reviews.isNotEmpty) ...[
                _RatingSummary(reviews: state.reviews, average: state.average),
                const SizedBox(height: 14),
              ],
              if (state.loading)
                const Padding(padding: EdgeInsets.all(16), child: Center(child: CircularProgressIndicator()))
              else if (state.error != null)
                Text(state.error!, style: TextStyle(color: theme.colorScheme.error))
              else if (state.reviews.isEmpty)
                Text(context.l10n.noReviews,
                    style: TextStyle(color: theme.colorScheme.outline))
              else
                for (final r in state.reviews)
                  Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: ListTile(
                      leading: CircleAvatar(child: Text(r.userName.characters.first.toUpperCase())),
                      title: Row(
                        children: [
                          Expanded(child: Text(r.userName, style: const TextStyle(fontWeight: FontWeight.w700))),
                          RatingStars(value: r.rating.toDouble(), size: 16),
                        ],
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (r.text.isNotEmpty) Text(r.text),
                          if (r.createdAt != null)
                            Text(localDate(context, r.createdAt!), style: theme.textTheme.bodySmall),
                        ],
                      ),
                      trailing: r.userId == cubit.myId
                          ? IconButton(
                              tooltip: context.l10n.deleteMyReview,
                              icon: const Icon(Icons.delete_outline),
                              onPressed: () => cubit.delete(r),
                            )
                          : null,
                    ),
                  ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _write(BuildContext context, ReviewsCubit cubit) async {
    final messenger = ScaffoldMessenger.of(context);
    final error = await showModalBottomSheet<String?>(
      context: context,
      isScrollControlled: true,
      builder: (_) => _WriteSheet(cubit: cubit),
    );
    if (error != null) messenger.showSnackBar(SnackBar(content: Text(error)));
  }
}

class _WriteSheet extends StatefulWidget {
  final ReviewsCubit cubit;

  const _WriteSheet({required this.cubit});

  @override
  State<_WriteSheet> createState() => _WriteSheetState();
}

class _WriteSheetState extends State<_WriteSheet> {
  int _rating = 5;
  bool _sending = false;
  final _text = TextEditingController();

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 20, 20, 20 + MediaQuery.of(context).viewInsets.bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(context.l10n.yourReview, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var i = 1; i <= 5; i++)
                IconButton(
                  onPressed: () => setState(() => _rating = i),
                  // Звезда «подпрыгивает», когда становится выбранной
                  icon: AnimatedScale(
                    scale: i <= _rating ? 1.2 : 1,
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.easeOutBack,
                    child: Icon(i <= _rating ? Icons.star_rounded : Icons.star_border_rounded,
                        color: Colors.amber, size: 36),
                  ),
                ),
            ],
          ),
          TextField(
            controller: _text,
            maxLines: 4,
            maxLength: 300,
            decoration: InputDecoration(hintText: context.l10n.reviewHint),
          ),
          const SizedBox(height: 8),
          FilledButton(
            onPressed: _sending
                ? null
                : () async {
                    setState(() => _sending = true);
                    final error = await widget.cubit.add(_rating, _text.text);
                    if (context.mounted) Navigator.pop(context, error);
                  },
            child: Text(_sending ? context.l10n.sending : context.l10n.publish),
          ),
        ],
      ),
    );
  }
}

/// Сводка как в магазинах: большая оценка слева, полоски 5★…1★ справа.
class _RatingSummary extends StatelessWidget {
  final List<Review> reviews;
  final double average;

  const _RatingSummary({required this.reviews, required this.average});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: scheme.surfaceContainerHighest, borderRadius: BorderRadius.circular(18)),
      child: Row(
        children: [
          Column(
            children: [
              Text(average.toStringAsFixed(1),
                  style: const TextStyle(fontSize: 44, fontWeight: FontWeight.w900, height: 1)),
              const SizedBox(height: 4),
              RatingStars(value: average, size: 16),
              const SizedBox(height: 4),
              Text(RatingRow.countLabel(context, reviews.length), style: TextStyle(color: scheme.outline, fontSize: 12)),
            ],
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              children: [
                for (var star = 5; star >= 1; star--)
                  _Bar(
                    star: star,
                    count: reviews.where((r) => r.rating == star).length,
                    total: reviews.length,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  final int star;
  final int count;
  final int total;

  const _Bar({required this.star, required this.count, required this.total});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          SizedBox(width: 14, child: Text('$star', style: const TextStyle(fontSize: 12))),
          const Icon(Icons.star_rounded, size: 14, color: Colors.amber),
          const SizedBox(width: 6),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              // Полоска «вырастает» до нужной длины
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: total == 0 ? 0 : count / total),
                duration: const Duration(milliseconds: 700),
                curve: Curves.easeOutCubic,
                builder: (context, v, _) => LinearProgressIndicator(
                  value: v,
                  minHeight: 8,
                  color: Colors.amber,
                  backgroundColor: scheme.outlineVariant.withValues(alpha: 0.4),
                ),
              ),
            ),
          ),
          SizedBox(width: 26, child: Text('$count', textAlign: TextAlign.end, style: const TextStyle(fontSize: 12))),
        ],
      ),
    );
  }
}
