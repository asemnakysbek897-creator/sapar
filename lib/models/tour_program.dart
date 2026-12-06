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

  static String hoursLabel(double h) =>
      h < 1 ? 'меньше часа' : (h == h.roundToDouble() ? '≈ ${h.toInt()} ч' : '≈ ${h.toStringAsFixed(1)} ч');

  static List<ProgramStep> build(Place place, TourOption tour, String start, Branch branch) {
    final name = place.name;
    final road = (branch.hoursTo(place) * 60).round();
    return switch (tour) {
      TourOption.excursion => [
          ProgramStep('', _at(start, 0), '👋', 'Встреча с гидом: $name'),
          ProgramStep('', _at(start, 15), '🚶', 'Прогулка по главным точкам с рассказом гида'),
          ProgramStep('', _at(start, 90), '📸', 'Фотостоп и свободное время'),
          ProgramStep('', _at(start, 150), '☕', 'Чай с баурсаками и истории о месте'),
          ProgramStep('', _at(start, 210), '🏁', 'Окончание экскурсии'),
        ],
      TourOption.dayTour => [
          ProgramStep('', _at(start, 0), '🚌', 'Сбор группы и выезд ${branch.fromCity}'),
          ProgramStep('', _at(start, road), '📍', 'Прибытие: $name'),
          ProgramStep('', _at(start, road + 15), '🥾', 'Прогулка с гидом'),
          ProgramStep('', _at(start, road + 150), '🍲', 'Обед: бешбармак или плов'),
          ProgramStep('', _at(start, road + 210), '📸', 'Свободное время и фото'),
          ProgramStep('', _at(start, road + 270), '🚌', 'Выезд обратно'),
          ProgramStep('', _at(start, road * 2 + 270), '🏠', 'Возвращение в ${branch.city}'),
        ],
      TourOption.twoDays when road > 8 * 60 => [
          // Далеко: едем ночью, чтобы утром быть на месте
          ProgramStep('Накануне', '20:00', '🚌', 'Выезд ${branch.fromCity}, ночь в пути (${hoursLabel(road / 60)})'),
          ProgramStep('День 1', '08:00', '📍', 'Прибытие: $name'),
          ProgramStep('День 1', '08:30', '🍳', 'Завтрак'),
          ProgramStep('День 1', '10:00', '🥾', 'Прогулка с гидом'),
          ProgramStep('День 1', '14:00', '🍲', 'Обед'),
          ProgramStep('День 1', '20:00', '🔥', 'Ужин у костра: шашлык и лепёшки'),
          ProgramStep('День 2', '08:00', '🍳', 'Завтрак'),
          ProgramStep('День 2', '09:00', '📸', 'Утренняя прогулка и фото'),
          ProgramStep('День 2', '13:00', '🍲', 'Обед'),
          ProgramStep('День 2', '14:00', '🚌', 'Выезд обратно, ночь в пути'),
        ],
      TourOption.combo => const [],
      TourOption.twoDays => [
          ProgramStep('День 1', _at(start, 0), '🚌', 'Сбор группы и выезд ${branch.fromCity}'),
          ProgramStep('День 1', _at(start, road), '🏕️', 'Прибытие: $name, заселение'),
          ProgramStep('День 1', _at(start, road + 60), '🍲', 'Обед'),
          ProgramStep('День 1', _at(start, road + 120), '🥾', 'Прогулка с гидом'),
          ProgramStep('День 1', '20:00', '🔥', 'Ужин у костра: шашлык и лепёшки'),
          ProgramStep('День 2', '08:00', '🍳', 'Завтрак'),
          ProgramStep('День 2', '09:00', '📸', 'Утренняя прогулка и фото'),
          ProgramStep('День 2', '13:00', '🍲', 'Обед'),
          ProgramStep('День 2', '14:00', '🚌', 'Выезд обратно'),
          ProgramStep('День 2', _at('14:00', road), '🏠', 'Возвращение в ${branch.city}'),
        ],
    };
  }
}
