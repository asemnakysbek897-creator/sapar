import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../bloc/trips/trips_cubit.dart';
import '../bloc/trips/trips_state.dart';
import '../models/booking.dart';
import '../utils/constants.dart';
import '../utils/formatters.dart';
import '../utils/service_locator.dart';
import '../widgets/appear.dart';
import '../widgets/empty_state.dart';
import '../utils/l10n.dart';

/// Вкладка «Мои поездки»: брони из Firestore. Можно изменить или отменить.
class TripsScreen extends StatelessWidget {
  const TripsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<TripsCubit>()..start(),
      child: Scaffold(
        appBar: AppBar(title: Text(context.l10n.myTrips)),
        body: BlocConsumer<TripsCubit, TripsState>(
          listenWhen: (prev, next) => next.error != null || next.info != null,
          listener: (context, state) => ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(state.error ?? state.info!))),
          builder: (context, state) {
            if (state.loading) return const Center(child: CircularProgressIndicator());
            if (state.trips.isEmpty) {
              return EmptyState(
                icon: Icons.luggage_rounded,
                title: context.l10n.noTrips,
                message: context.l10n.noTripsText,
                actionLabel: context.l10n.choosePlace,
                onAction: () => context.go(AppRoutes.places),
              );
            }
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.trips.length,
              itemBuilder: (context, i) => Appear(
                key: ValueKey(state.trips[i].id),
                index: i,
                child: _TripCard(trip: state.trips[i]),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _TripCard extends StatelessWidget {
  final Booking trip;

  const _TripCard({required this.trip});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cubit = context.read<TripsCubit>();
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 8, 14),
        child: Row(
          children: [
            Text(trip.tour.emoji, style: const TextStyle(fontSize: 38)),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(trip.placeName, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                  Text(tourTitle(context, trip.tour)),
                  Text(context.l10n.tripDateLine(localDate(context, trip.date), trip.time, context.l10n.people(trip.people)),
                      style: TextStyle(color: theme.colorScheme.outline)),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: const Color(0xFF2EAD5B).withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(context.l10n.paid,
                            style: const TextStyle(color: Color(0xFF2EAD5B), fontWeight: FontWeight.w700)),
                      ),
                      const SizedBox(width: 8),
                      Text(money(trip.total), style: const TextStyle(fontWeight: FontWeight.w800)),
                    ],
                  ),
                  Text('🚌 ${cityName(context, trip.branch)}, ${trip.branch.meetingPoint}', style: theme.textTheme.bodySmall),
                  Text('${trip.language.flag} ${context.l10n.guideCode(trip.guideName, trip.code)}', style: theme.textTheme.bodySmall),
                ],
              ),
            ),
            PopupMenuButton<String>(
              onSelected: (action) async {
                if (action == 'edit') {
                  final changed = await showModalBottomSheet<Booking>(
                    context: context,
                    isScrollControlled: true,
                    builder: (_) => _EditSheet(trip: trip),
                  );
                  if (changed != null) cubit.update(trip, changed);
                } else if (action == 'cancel') {
                  final ok = await showDialog<bool>(
                    context: context,
                    builder: (dialogContext) => AlertDialog(
                      title: Text(context.l10n.cancelBookingQuestion),
                      content: Text('${trip.placeName}, ${localDate(context, trip.date)}'),
                      actions: [
                        TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: Text(context.l10n.no)),
                        FilledButton(onPressed: () => Navigator.pop(dialogContext, true), child: Text(context.l10n.cancelConfirm)),
                      ],
                    ),
                  );
                  if (ok == true) cubit.cancel(trip);
                }
              },
              itemBuilder: (_) => [
                PopupMenuItem(value: 'edit', child: Text(context.l10n.editMenu)),
                PopupMenuItem(value: 'cancel', child: Text(context.l10n.cancelMenu)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Нижняя панель: поменять дату и количество людей (Update в Firestore).
class _EditSheet extends StatefulWidget {
  final Booking trip;

  const _EditSheet({required this.trip});

  @override
  State<_EditSheet> createState() => _EditSheetState();
}

class _EditSheetState extends State<_EditSheet> {
  late DateTime _date = widget.trip.date;
  late int _people = widget.trip.people;

  @override
  Widget build(BuildContext context) {
    final changed = widget.trip.copyWith(date: _date, people: _people);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(context.l10n.editTrip, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            icon: const Icon(Icons.calendar_month),
            label: Text(localDate(context, _date)),
            onPressed: () async {
              final now = DateTime.now();
              final picked = await showDatePicker(
                context: context,
                initialDate: _date.isBefore(now) ? now.add(const Duration(days: 1)) : _date,
                firstDate: now.add(const Duration(days: 1)),
                lastDate: now.add(const Duration(days: 365)),
              );
              if (picked != null) setState(() => _date = picked);
            },
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              IconButton.filledTonal(
                  onPressed: _people > 1 ? () => setState(() => _people--) : null, icon: const Icon(Icons.remove)),
              Expanded(child: Center(child: Text(context.l10n.people(_people)))),
              IconButton.filledTonal(
                  onPressed: _people < 20 ? () => setState(() => _people++) : null, icon: const Icon(Icons.add)),
            ],
          ),
          const SizedBox(height: 12),
          Text(context.l10n.newTotal(money(changed.total)), textAlign: TextAlign.center),
          const SizedBox(height: 16),
          FilledButton(onPressed: () => Navigator.pop(context, changed), child: Text(context.l10n.save)),
        ],
      ),
    );
  }
}
