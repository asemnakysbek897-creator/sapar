/// Проверки полей форм. Возвращают текст ошибки или null, если всё верно.
class Validators {
  static final _emailRegExp = RegExp(r'^[\w.+-]+@[\w-]+\.[\w.-]+$');

  static String? email(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Введите email';
    if (!_emailRegExp.hasMatch(v)) return 'Некорректный email';
    return null;
  }

  static String? password(String? value) {
    final v = value ?? '';
    if (v.isEmpty) return 'Введите пароль';
    if (v.length < 6) return 'Минимум 6 символов';
    return null;
  }

  static String? name(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Введите имя';
    if (v.length < 2) return 'Имя слишком короткое';
    return null;
  }

  /// Телефон: +7 и 10 цифр или 11 цифр, пробелы и дефисы можно.
  static String? phone(String? value) {
    final digits = (value ?? '').replaceAll(RegExp(r'[\s\-()+]'), '');
    if (digits.isEmpty) return 'Введите номер телефона';
    if (!RegExp(r'^\d{10,12}$').hasMatch(digits)) return 'Неверный номер телефона';
    return null;
  }
}
