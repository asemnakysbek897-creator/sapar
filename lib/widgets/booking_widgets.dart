import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../services/booking_service.dart';
import '../utils/l10n.dart';

/// Полоска «Свободно 9 из 12 мест»: заполняется с анимацией.
class SeatsBar extends StatelessWidget {
  final int? seatsLeft;
  final bool loading;

  const SeatsBar({required this.seatsLeft, required this.loading});

  @override
  Widget build(BuildContext context) {
    if (loading || seatsLeft == null) return const LinearProgressIndicator();
    const total = BookingService.capacity;
    final left = seatsLeft!;
    final color = left == 0 ? Colors.red : (left <= 3 ? Colors.orange : const Color(0xFF2EAD5B));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(left == 0 ? context.l10n.noSeatsLeft : context.l10n.seatsFree(left, total),
            style: TextStyle(color: color, fontWeight: FontWeight.w700)),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: (total - left) / total),
            duration: const Duration(milliseconds: 700),
            curve: Curves.easeOutCubic,
            builder: (context, value, _) => LinearProgressIndicator(
              value: value,
              minHeight: 10,
              color: color,
              backgroundColor: color.withValues(alpha: 0.15),
            ),
          ),
        ),
      ],
    );
  }
}

/// Полоска ближайших 14 дней: под каждой датой — сколько мест осталось.
class DayStrip extends StatelessWidget {
  final List<DateTime> days;
  final Map<DateTime, int>? seats;
  final DateTime? selected;
  final ValueChanged<DateTime> onSelect;

  const DayStrip({required this.days, required this.seats, required this.selected, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SizedBox(
      height: 108, // хватает места дню, дате, месяцу и «N мест» (раньше было переполнение на 3 px)
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: days.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final day = days[i];
          final left = seats?[day];
          final isSelected = selected != null &&
              selected!.year == day.year && selected!.month == day.month && selected!.day == day.day;
          final full = left == 0;
          final color = left == null
              ? scheme.outline
              : (full ? Colors.red : (left <= 3 ? Colors.orange : const Color(0xFF2EAD5B)));
          return GestureDetector(
            onTap: full ? null : () => onSelect(day),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              width: 68,
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? scheme.primary : scheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Opacity(
                opacity: full ? 0.45 : 1,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(DateFormat.E(context.lang).format(day),
                        style: TextStyle(color: isSelected ? Colors.white70 : scheme.outline, fontSize: 12)),
                    Text('${day.day}',
                        style: TextStyle(
                            fontSize: 22, fontWeight: FontWeight.w900, color: isSelected ? Colors.white : null)),
                    Text(DateFormat.MMM(context.lang).format(day),
                        style: TextStyle(color: isSelected ? Colors.white70 : scheme.outline, fontSize: 12)),
                    const SizedBox(height: 2),
                    Text(left == null ? '…' : (full ? context.l10n.none : context.l10n.seatsShort(left)),
                        style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            color: isSelected ? Colors.white : color)),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
