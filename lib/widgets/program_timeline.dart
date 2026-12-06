import 'package:flutter/material.dart';

import '../models/tour_program.dart';

/// Программа тура в виде линии времени: точки соединены вертикальной линией.
class ProgramTimeline extends StatelessWidget {
  final List<ProgramStep> steps;

  const ProgramTimeline({super.key, required this.steps});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final children = <Widget>[];
    String? lastDay;
    for (var i = 0; i < steps.length; i++) {
      final s = steps[i];
      if (s.day.isNotEmpty && s.day != lastDay) {
        children.add(Padding(
          padding: EdgeInsets.only(top: i == 0 ? 0 : 8, bottom: 6),
          child: Text(s.day, style: TextStyle(fontWeight: FontWeight.w900, color: scheme.primary)),
        ));
        lastDay = s.day;
      }
      final isLast = i == steps.length - 1;
      children.add(
        // Каждый пункт плавно проявляется чуть позже предыдущего
        TweenAnimationBuilder<double>(
          key: ValueKey('${s.time}-${s.title}'),
          tween: Tween(begin: 0, end: 1),
          duration: Duration(milliseconds: 250 + i * 70),
          builder: (context, v, child) => Opacity(
            opacity: v,
            child: Transform.translate(offset: Offset(20 * (1 - v), 0), child: child),
          ),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  width: 52,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(s.time, style: const TextStyle(fontWeight: FontWeight.w800)),
                  ),
                ),
                Column(
                  children: [
                    Container(
                      width: 14,
                      height: 14,
                      margin: const EdgeInsets.only(top: 3),
                      decoration: BoxDecoration(color: scheme.primary, shape: BoxShape.circle),
                    ),
                    if (!isLast) Expanded(child: Container(width: 2, color: scheme.primary.withValues(alpha: 0.3))),
                  ],
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: Text('${s.emoji} ${s.title}'),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: children);
  }
}
