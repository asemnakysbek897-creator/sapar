import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

/// Деньги: 25000 → «25 000 ₸».
String money(int value) => '${NumberFormat.decimalPattern('ru').format(value)} ₸';

const _months = [
  'января', 'февраля', 'марта', 'апреля', 'мая', 'июня',
  'июля', 'августа', 'сентября', 'октября', 'ноября', 'декабря',
];

/// Дата: 2026-12-20 → «20 декабря 2026».
String niceDate(DateTime d) => '${d.day} ${_months[d.month - 1]} ${d.year}';

const _monthsShort = ['янв', 'фев', 'мар', 'апр', 'мая', 'июн', 'июл', 'авг', 'сен', 'окт', 'ноя', 'дек'];
const _weekdays = ['Пн', 'Вт', 'Ср', 'Чт', 'Пт', 'Сб', 'Вс'];

String monthShort(DateTime d) => _monthsShort[d.month - 1];
String weekdayShort(DateTime d) => _weekdays[d.weekday - 1];

/// Людей: 1 человек, 2 человека, 5 человек.
String peopleLabel(int n) {
  if (n % 10 == 1 && n % 100 != 11) return '$n человек';
  if ([2, 3, 4].contains(n % 10) && ![12, 13, 14].contains(n % 100)) return '$n человека';
  return '$n человек';
}

/// Номер карты по 4 цифры: 4242 4242 4242 4242.
class CardNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    final digits = newValue.text.replaceAll(RegExp(r'\D'), '');
    final cut = digits.length > 16 ? digits.substring(0, 16) : digits;
    final buffer = StringBuffer();
    for (var i = 0; i < cut.length; i++) {
      if (i > 0 && i % 4 == 0) buffer.write(' ');
      buffer.write(cut[i]);
    }
    final text = buffer.toString();
    return TextEditingValue(text: text, selection: TextSelection.collapsed(offset: text.length));
  }
}

/// Срок карты: 1228 → 12/28.
class ExpiryFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    final digits = newValue.text.replaceAll(RegExp(r'\D'), '');
    final cut = digits.length > 4 ? digits.substring(0, 4) : digits;
    final text = cut.length > 2 ? '${cut.substring(0, 2)}/${cut.substring(2)}' : cut;
    return TextEditingValue(text: text, selection: TextSelection.collapsed(offset: text.length));
  }
}
