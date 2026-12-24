import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/booking.dart';
import '../models/branch.dart';
import '../models/guide.dart';
import '../models/place.dart';
import '../models/tour_option.dart';
import '../models/tour_program.dart';
import '../repositories/booking_repository.dart';
import '../services/booking_service.dart';
import '../utils/constants.dart';
import '../utils/formatters.dart';
import '../utils/result.dart';
import '../utils/service_locator.dart';
import '../widgets/place_image.dart';
import '../widgets/booking_widgets.dart';
import '../widgets/program_timeline.dart';
import '../utils/l10n.dart';
import '../l10n/content_tr.dart';

/// Бронирование: филиал, формат, дата и места, время выезда, язык и гид,
/// питание, программа тура, количество людей и итоговая цена.
class BookingScreen extends StatefulWidget {
  final Place place;

  const BookingScreen({super.key, required this.place});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  late Branch _branch = Branch.nearest(widget.place);
  late TourOption _tour = _firstFitting();
  late String _time = _tour.departures.first;
  TourLanguage _language = TourLanguage.ru;
  Guide? _guide;
  DateTime? _date;
  int _people = 1;
  int? _seatsLeft;
  bool _loadingSeats = false;
  Map<DateTime, int>? _seatsByDay;

  /// Ближайшие 14 дней.
  final List<DateTime> _days = List.generate(14, (i) {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day + 1 + i);
  });

  double get _hours => _branch.hoursTo(widget.place);
  int get _price => _tour.priceFor(_hours);
  int get _total => _price * _people;
  List<Guide> get _guides => Guide.forBranch(_branch, _language);

  TourOption _firstFitting() =>
      TourOption.single.firstWhere((t) => t == TourOption.dayTour && t.fits(_hours), orElse: () {
        return TourOption.single.firstWhere((t) => t.fits(_hours));
      });

  @override
  void initState() {
    super.initState();
    _guide = _guides.isEmpty ? null : _guides.first;
    _loadDays();
  }

  /// Места по датам зависят от филиала: у каждого свой автобус.
  Future<void> _loadDays() async {
    setState(() => _seatsByDay = null);
    final result = await sl<BookingRepository>().seatsForDates(widget.place.id, _branch, _days);
    if (!mounted) return;
    setState(() => _seatsByDay = switch (result) {
          Ok(:final data) => data,
          Err() => {for (final d in _days) d: BookingService.capacity},
        });
  }

  Future<void> _loadSeats(DateTime date) async {
    setState(() {
      _loadingSeats = true;
      _seatsLeft = null;
    });
    final result = await sl<BookingRepository>().seatsLeft(widget.place.id, _branch, date);
    if (!mounted) return;
    setState(() {
      _loadingSeats = false;
      _seatsLeft = switch (result) { Ok(:final data) => data, Err() => BookingService.capacity };
      if (_seatsLeft! > 0 && _people > _seatsLeft!) _people = _seatsLeft!;
    });
  }

  void _selectBranch(Branch branch) {
    setState(() {
      _branch = branch;
      if (!_tour.fits(_hours)) _tour = _firstFitting();
      _time = _tour.departures.first;
      _guide = _guides.isEmpty ? null : _guides.first;
    });
    _loadDays();
    if (_date != null) _loadSeats(_date!);
  }

  void _selectLanguage(TourLanguage language) {
    setState(() {
      _language = language;
      if (_guide == null || !_guide!.languages.contains(language)) {
        _guide = _guides.isEmpty ? null : _guides.first;
      }
    });
  }

  void _selectDay(DateTime day) {
    setState(() => _date = day);
    _loadSeats(day);
  }

  Future<void> _pickDate() async {
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    final picked = await showDatePicker(
      context: context,
      initialDate: _date ?? tomorrow,
      firstDate: tomorrow,
      lastDate: DateTime.now().add(const Duration(days: 365)),
      helpText: context.l10n.tripDate,
    );
    if (picked != null) _selectDay(picked);
  }

  void _goToPayment() {
    String? problem;
    if (_date == null) problem = context.l10n.chooseDate;
    if (_seatsLeft == 0) problem = context.l10n.noSeatsChooseOther;
    if (_guide == null) problem = context.l10n.chooseGuide;
    if (problem != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(problem)));
      return;
    }
    final draft = Booking(
      placeId: widget.place.id,
      placeName: widget.place.name,
      tour: _tour,
      date: _date!,
      time: _time,
      branch: _branch,
      language: _language,
      guideName: _guide!.name,
      people: _people,
      pricePerPerson: _price,
      code: Booking.newCode(),
    );
    context.push('${AppRoutes.places}/place/${widget.place.id}/pay', extra: draft);
  }

  Widget _title(String text) => Padding(
        padding: const EdgeInsets.only(top: 26, bottom: 10),
        child: Text(text, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
      );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final note = TextStyle(color: scheme.outline);
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.booking)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Stack(
              children: [
                PlaceImage(place: widget.place, height: 130),
                Positioned(
                  left: 14,
                  bottom: 12,
                  right: 14,
                  child: Text(widget.place.title,
                      style: const TextStyle(
                          color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900, shadows: [Shadow(blurRadius: 8)])),
                ),
              ],
            ),
          ),

          // 1. Филиал
          _title(context.l10n.whereFrom),
          SegmentedButton<Branch>(
            segments: [
              for (final b in Branch.values) ButtonSegment(value: b, label: Text(b.city)),
            ],
            selected: {_branch},
            onSelectionChanged: (s) => _selectBranch(s.first),
          ),
          const SizedBox(height: 8),
          Text(context.l10n.meetingPoint('${cityName(context, _branch)}, ${_branch.meetingPoint}'), style: note),
          Text(context.l10n.onTheWay(TourProgram.hoursLabel(context.l10n, _hours)), style: note),

          // 2. Формат
          _title(context.l10n.tourFormat),
          for (final option in TourOption.single)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _TourTile(
                option: option,
                price: option.priceFor(_hours),
                selected: option == _tour,
                note: option.fits(_hours) ? null : context.l10n.tooFar(fromCity(context, _branch)),
                onTap: option.fits(_hours)
                    ? () => setState(() {
                          _tour = option;
                          _time = option.departures.first;
                        })
                    : null,
              ),
            ),

          // 3. Дата
          _title(context.l10n.dateAndSeats),
          DayStrip(days: _days, seats: _seatsByDay, selected: _date, onSelect: _selectDay),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: _pickDate,
            icon: const Icon(Icons.calendar_month),
            label: Text(_date == null ? context.l10n.otherDate : context.l10n.selectedDate(localDate(context, _date!))),
            style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(48)),
          ),
          if (_date != null) ...[
            const SizedBox(height: 12),
            SeatsBar(seatsLeft: _seatsLeft, loading: _loadingSeats),
          ],

          // 4. Время
          _title(context.l10n.departureTime),
          Wrap(
            spacing: 10,
            children: [
              for (final t in _tour.departures)
                ChoiceChip(
                  avatar: const Icon(Icons.schedule, size: 18),
                  label: Text(t),
                  selected: t == _time,
                  onSelected: (_) => setState(() => _time = t),
                ),
            ],
          ),

          // 5. Язык и гид
          _title(context.l10n.excursionLanguage),
          SegmentedButton<TourLanguage>(
            segments: [
              for (final l in TourLanguage.values) ButtonSegment(value: l, label: Text('${l.flag} ${l.label}')),
            ],
            selected: {_language},
            onSelectionChanged: (s) => _selectLanguage(s.first),
          ),
          _title(context.l10n.guide),
          if (_guides.isEmpty)
            Text(context.l10n.noGuideLang(cityName(context, _branch)), style: TextStyle(color: scheme.error))
          else
            for (final g in _guides)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: g == _guide ? scheme.primary : scheme.outlineVariant, width: 2),
                    color: g == _guide ? scheme.primaryContainer : null,
                  ),
                  child: ListTile(
                    onTap: () => setState(() => _guide = g),
                    leading: CircleAvatar(radius: 22, child: Text(g.emoji, style: const TextStyle(fontSize: 24))),
                    title: Text(g.name, style: const TextStyle(fontWeight: FontWeight.w800)),
                    subtitle: Text('${tr(context, g.about)}\n${context.l10n.guideExperience(g.years, g.languagesLabel)}'),
                    isThreeLine: true,
                    trailing: g == _guide ? Icon(Icons.check_circle, color: scheme.primary) : null,
                  ),
                ),
              ),
          Text(context.l10n.guidesFictional, style: theme.textTheme.bodySmall?.copyWith(color: scheme.outline)),

          // 6. Питание
          _title(context.l10n.mealsIncluded),
          for (final meal in _tour.meals)
            Padding(padding: const EdgeInsets.only(bottom: 6), child: Text(tr(context, meal))),

          // 7. Программа
          _title(context.l10n.whatAwaits),
          ProgramTimeline(
              steps: TourProgram.build(context.l10n, widget.place, _tour, _time, _branch,
                  fromCity(context, _branch), cityName(context, _branch))),
          Text(context.l10n.timeApprox,
              style: theme.textTheme.bodySmall?.copyWith(color: scheme.outline)),

          // 8. Люди и цена
          _title(context.l10n.howMany),
          Row(
            children: [
              IconButton.filledTonal(
                onPressed: _people > 1 ? () => setState(() => _people--) : null,
                icon: const Icon(Icons.remove),
              ),
              Expanded(
                child: Center(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    transitionBuilder: (child, animation) => ScaleTransition(scale: animation, child: child),
                    child: Text(peopleLabel(_people), key: ValueKey(_people), style: theme.textTheme.titleLarge),
                  ),
                ),
              ),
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
            child: Column(
              children: [
                _Line(label: '${_tour.emoji} ${tourTitle(context, _tour)}', value: context.l10n.pricePerPersonShort(money(_price))),
                _Line(label: context.l10n.quantity, value: '× $_people'),
                _Line(label: context.l10n.includedItems, value: context.l10n.included),
                const Divider(height: 24),
                Row(
                  children: [
                    Text(context.l10n.total, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900)),
                    const Spacer(),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      transitionBuilder: (child, animation) => FadeTransition(
                        opacity: animation,
                        child: SlideTransition(
                          position: Tween(begin: const Offset(0, 0.5), end: Offset.zero).animate(animation),
                          child: child,
                        ),
                      ),
                      child: Text(money(_total),
                          key: ValueKey(_total),
                          style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900, color: scheme.primary)),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Text(context.l10n.pricesDemo, style: theme.textTheme.bodySmall?.copyWith(color: scheme.outline)),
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

class _TourTile extends StatelessWidget {
  final TourOption option;
  final bool selected;
  final VoidCallback? onTap;
  final String? note;
  final int price;

  const _TourTile({required this.option, required this.selected, required this.onTap, required this.price, this.note});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    // AnimatedContainer: рамка и фон плавно меняются при выборе
    return Opacity(
      opacity: onTap == null ? 0.5 : 1,
      child: AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      decoration: BoxDecoration(
        color: selected ? scheme.primaryContainer : scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: selected ? scheme.primary : Colors.transparent, width: 2),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Text(option.emoji, style: const TextStyle(fontSize: 30)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(option.title, style: const TextStyle(fontWeight: FontWeight.w800)),
                    Text(note ?? option.includes, style: TextStyle(color: note != null ? scheme.error : scheme.outline)),
                  ],
                ),
              ),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: Text(money(price), key: ValueKey(price), style: const TextStyle(fontWeight: FontWeight.w800)),
              ),
            ],
          ),
        ),
      ),
    ),
    );
  }
}

class _Line extends StatelessWidget {
  final String label;
  final String value;

  const _Line({required this.label, required this.value});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: Row(children: [Expanded(child: Text(label)), Text(value)]),
      );
}

