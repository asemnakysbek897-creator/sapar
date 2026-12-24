import '../l10n/app_localizations.dart';
import 'branch.dart';
import 'place.dart';
import 'tour_option.dart';

/// Один пункт программы тура: время, эмодзи и что происходит.
class ProgramStep {
  final String day;
  final String time;
  final String emoji;
  final String title;

  const ProgramStep(this.day, this.time, this.emoji, this.title);
}

/// Программа тура. Время примерное: считается от времени выезда
/// и от того, сколько ехать от выбранного филиала до места.
class TourProgram {
  static String _at(String start, int minutes) {
    final parts = start.split(':');
    final total = int.parse(parts[0]) * 60 + int.parse(parts[1]) + minutes;
    final h = (total ~/ 60) % 24;
    final m = total % 60;
    return '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}';
  }

  static String hoursLabel(AppLocalizations l, double h) => h < 1
      ? l.hoursLess
      : l.hoursApprox(h == h.roundToDouble() ? '${h.toInt()}' : h.toStringAsFixed(1));

  /// [l] — переводы, [from] — «из Алматы», [city] — «Алматы» на языке приложения.
  static List<ProgramStep> build(
      AppLocalizations l, Place place, TourOption tour, String start, Branch branch, String from, String city) {
    final name = place.title;
    final d1 = l.progDay(1), d2 = l.progDay(2);
    final road = (branch.hoursTo(place) * 60).round();
    return switch (tour) {
      TourOption.excursion => [
          ProgramStep('', _at(start, 0), '👋', l.progMeetGuide(name)),
          ProgramStep('', _at(start, 15), '🚶', l.progWalkMain),
          ProgramStep('', _at(start, 90), '📸', l.progPhotoFree),
          ProgramStep('', _at(start, 150), '☕', l.progTeaStories),
          ProgramStep('', _at(start, 210), '🏁', l.progEndExcursion),
        ],
      TourOption.dayTour => [
          ProgramStep('', _at(start, 0), '🚌', l.progGatherDepart(from)),
          ProgramStep('', _at(start, road), '📍', l.progArrive(name)),
          ProgramStep('', _at(start, road + 15), '🥾', l.progWalkGuide),
          ProgramStep('', _at(start, road + 150), '🍲', l.progLunchBesh),
          ProgramStep('', _at(start, road + 210), '📸', l.progFreePhoto),
          ProgramStep('', _at(start, road + 270), '🚌', l.progDepartBack),
          ProgramStep('', _at(start, road * 2 + 270), '🏠', l.progReturnTo(city)),
        ],
      TourOption.twoDays when road > 8 * 60 => [
          // Далеко: едем ночью, чтобы утром быть на месте
          ProgramStep(l.progEve, '20:00', '🚌', l.progNightDepart(from, hoursLabel(l, road / 60))),
          ProgramStep(d1, '08:00', '📍', l.progArrive(name)),
          ProgramStep(d1, '08:30', '🍳', l.progBreakfast),
          ProgramStep(d1, '10:00', '🥾', l.progWalkGuide),
          ProgramStep(d1, '14:00', '🍲', l.progLunch),
          ProgramStep(d1, '20:00', '🔥', l.progCampfire),
          ProgramStep(d2, '08:00', '🍳', l.progBreakfast),
          ProgramStep(d2, '09:00', '📸', l.progMorningWalk),
          ProgramStep(d2, '13:00', '🍲', l.progLunch),
          ProgramStep(d2, '14:00', '🚌', l.progDepartBackNight),
        ],
      TourOption.combo => const [],
      TourOption.twoDays => [
          ProgramStep(d1, _at(start, 0), '🚌', l.progGatherDepart(from)),
          ProgramStep(d1, _at(start, road), '🏕️', l.progArriveCheckin(name)),
          ProgramStep(d1, _at(start, road + 60), '🍲', l.progLunch),
          ProgramStep(d1, _at(start, road + 120), '🥾', l.progWalkGuide),
          ProgramStep(d1, '20:00', '🔥', l.progCampfire),
          ProgramStep(d2, '08:00', '🍳', l.progBreakfast),
          ProgramStep(d2, '09:00', '📸', l.progMorningWalk),
          ProgramStep(d2, '13:00', '🍲', l.progLunch),
          ProgramStep(d2, '14:00', '🚌', l.progDepartBack),
          ProgramStep(d2, _at('14:00', road), '🏠', l.progReturnTo(city)),
        ],
    };
  }
}
