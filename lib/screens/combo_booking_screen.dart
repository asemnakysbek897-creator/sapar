import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/booking.dart';
import '../models/branch.dart';
import '../models/combo.dart';
import '../models/guide.dart';
import '../models/tour_option.dart';
import '../repositories/booking_repository.dart';
import '../services/booking_service.dart';
import '../utils/constants.dart';
import '../utils/formatters.dart';
import '../utils/result.dart';
import '../utils/service_locator.dart';
import '../widgets/booking_widgets.dart';
import '../utils/l10n.dart';
import '../l10n/content_tr.dart';

/// Бронирование комбо-тура: город, дата и места, язык, гид, люди и цена.
class ComboBookingScreen extends StatefulWidget {
  final Combo combo;

  const ComboBookingScreen({super.key, required this.combo});

  @override
  State<ComboBookingScreen> createState() => _ComboBookingScreenState();
}

class _ComboBookingScreenState extends State<ComboBookingScreen> {
  late Branch _branch = widget.combo.hub;
  TourLanguage _language = TourLanguage.ru;
  Guide? _guide;
  DateTime? _date;
  int _people = 1;
  int? _seatsLeft;
  bool _loadingSeats = false;
  Map<DateTime, int>? _seatsByDay;

  final List<DateTime> _days = List.generate(14, (i) {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day + 2 + i);
  });

  Combo get _combo => widget.combo;
  int get _price => _combo.priceFrom(_branch);
  int get _total => _price * _people;

  /// Группу ведут гиды того города, где начинается тур.
  List<Guide> get _guides => Guide.forBranch(_combo.hub, _language);

  @override
  void initState() {
    super.initState();
    _guide = _guides.isEmpty ? null : _guides.first;
    _loadDays();
  }

  Future<void> _loadDays() async {
    setState(() => _seatsByDay = null);
    final result = await sl<BookingRepository>().seatsForDates(_combo.id, _combo.hub, _days);
    if (!mounted) return;
    setState(() => _seatsByDay = switch (result) {
          Ok(:final data) => data,
          Err() => {for (final d in _days) d: BookingService.capacity},
        });
  }

  Future<void> _selectDay(DateTime day) async {
    setState(() {
      _date = day;
      _loadingSeats = true;
      _seatsLeft = null;
    });
    final result = await sl<BookingRepository>().seatsLeft(_combo.id, _combo.hub, day);
    if (!mounted) return;
    setState(() {
      _loadingSeats = false;
      _seatsLeft = switch (result) { Ok(:final data) => data, Err() => BookingService.capacity };
      if (_seatsLeft! > 0 && _people > _seatsLeft!) _people = _seatsLeft!;
    });
  }

  void _goToPayment() {
    String? problem;
    if (_date == null) problem = context.l10n.chooseStartDate;
    if (_seatsLeft == 0) problem = context.l10n.noSeats;
    if (_guide == null) problem = context.l10n.chooseGuide;
    if (problem != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(problem)));
      return;
    }
    final draft = Booking(
      placeId: _combo.id,
      placeName: 'Комбо: ${_combo.title}',
      tour: TourOption.combo,
      date: _date!,
      time: '08:00',
      // Места в группе считаются по городу старта тура
      branch: _combo.hub,
      language: _language,
      guideName: _guide!.name,
      people: _people,
      pricePerPerson: _price,
      code: Booking.newCode(),
    );
    context.push('${AppRoutes.places}/combo/${_combo.id}/pay', extra: draft);
  }

  Widget _title(String text) => Padding(
        padding: const EdgeInsets.only(top: 24, bottom: 10),
        child: Text(text, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
      );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final note = TextStyle(color: scheme.outline);
    return Scaffold(
      appBar: AppBar(title: Text('${_combo.emoji} ${tr(context, _combo.title)}')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          Text(context.l10n.comboInfo(_combo.days.length, _combo.placesCount), style: note),
          _title(context.l10n.whereAreYouFrom),
          SegmentedButton<Branch>(
            segments: [for (final b in Branch.values) ButtonSegment(value: b, label: Text(b.city))],
            selected: {_branch},
            onSelectionChanged: (s) => setState(() => _branch = s.first),
          ),
          const SizedBox(height: 8),
          Text(
            _branch == _combo.hub
                ? context.l10n.meetingPoint('${cityName(context, _combo.hub)}, ${_combo.hub.meetingPoint}')
                : context.l10n.trainIncluded(fromCity(context, _branch), cityName(context, _combo.hub), money(_combo.transferFrom(_branch))),
            style: note,
          ),
          _title(context.l10n.startDateAndSeats),
          DayStrip(days: _days, seats: _seatsByDay, selected: _date, onSelect: _selectDay),
          if (_date != null) ...[
            const SizedBox(height: 12),
            SeatsBar(seatsLeft: _seatsLeft, loading: _loadingSeats),
            const SizedBox(height: 6),
            Text(
              context.l10n.tourDates(localDate(context, _date!), localDate(context, _date!.add(Duration(days: _combo.days.length - 1)))),
              style: note,
            ),
          ],
          _title(context.l10n.excursionLanguage),
          SegmentedButton<TourLanguage>(
            segments: [
              for (final l in TourLanguage.values) ButtonSegment(value: l, label: Text('${l.flag} ${l.label}')),
            ],
            selected: {_language},
            onSelectionChanged: (s) => setState(() {
              _language = s.first;
              if (_guide == null || !_guide!.languages.contains(_language)) {
                _guide = _guides.isEmpty ? null : _guides.first;
              }
            }),
          ),
          _title(context.l10n.guide),
          for (final g in _guides)
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: g == _guide ? scheme.primary : Colors.transparent, width: 2),
              ),
              child: ListTile(
                onTap: () => setState(() => _guide = g),
                leading: CircleAvatar(child: Text(g.emoji, style: const TextStyle(fontSize: 22))),
                title: Text(g.name, style: const TextStyle(fontWeight: FontWeight.w800)),
                subtitle: Text('${tr(context, g.about)} · ${g.languagesLabel}'),
                trailing: g == _guide ? Icon(Icons.check_circle, color: scheme.primary) : null,
              ),
            ),
          Text(context.l10n.guidesFictional, style: theme.textTheme.bodySmall?.copyWith(color: scheme.outline)),
          _title(context.l10n.howMany),
          Row(
            children: [
              IconButton.filledTonal(
                  onPressed: _people > 1 ? () => setState(() => _people--) : null, icon: const Icon(Icons.remove)),
              Expanded(child: Center(child: Text(peopleLabel(_people), style: theme.textTheme.titleLarge))),
              IconButton.filledTonal(
                onPressed: _people < (_seatsLeft ?? 20).clamp(1, 20) ? () => setState(() => _people++) : null,
                icon: const Icon(Icons.add),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(color: scheme.primaryContainer, borderRadius: BorderRadius.circular(20)),
            child: Row(
              children: [
                Expanded(
                  child: Text(context.l10n.totalFor(context.l10n.people(_people)),
                      style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                ),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: Text(money(_total),
                      key: ValueKey(_total),
                      style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900, color: scheme.primary)),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          child: FilledButton.icon(
            onPressed: _goToPayment,
            icon: const Icon(Icons.credit_card),
            label: Text(context.l10n.goToPayment(money(_total))),
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(56)),
          ),
        ),
      ),
    );
  }
}
