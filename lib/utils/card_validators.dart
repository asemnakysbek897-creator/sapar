/// Проверки карты для демо-оплаты.
class CardValidators {
  /// Алгоритм Луна — так банки проверяют, что номер карты набран без ошибки.
  static bool luhn(String digits) {
    var sum = 0;
    var doubleIt = false;
    for (var i = digits.length - 1; i >= 0; i--) {
      var d = int.parse(digits[i]);
      if (doubleIt) {
        d *= 2;
        if (d > 9) d -= 9;
      }
      sum += d;
      doubleIt = !doubleIt;
    }
    return sum % 10 == 0;
  }

  static String? number(String? value) {
    final digits = (value ?? '').replaceAll(' ', '');
    if (digits.length != 16) return 'Введите 16 цифр карты';
    if (!luhn(digits)) return 'Неверный номер карты';
    return null;
  }

  static String? expiry(String? value) {
    final v = value ?? '';
    if (!RegExp(r'^\d{2}/\d{2}$').hasMatch(v)) return 'Формат ММ/ГГ';
    final month = int.parse(v.substring(0, 2));
    final year = 2000 + int.parse(v.substring(3));
    if (month < 1 || month > 12) return 'Неверный месяц';
    final now = DateTime.now();
    if (year < now.year || (year == now.year && month < now.month)) return 'Срок карты истёк';
    return null;
  }

  static String? cvv(String? value) =>
      RegExp(r'^\d{3}$').hasMatch(value ?? '') ? null : '3 цифры';

  static String? holder(String? value) =>
      (value ?? '').trim().length < 3 ? 'Имя как на карте' : null;
}
