/// Централизованная обработка ошибок.
///
/// Любой метод сервиса или репозитория возвращает Result:
/// Ok — всё получилось, внутри данные; Err — ошибка, внутри понятный Failure.
/// Так экран никогда не «падает» от исключения, а показывает сообщение.
/// Своя ошибка с готовым понятным текстом (например «Осталось только 2 места»).
class AppException implements Exception {
  final String message;
  const AppException(this.message);

  @override
  String toString() => message;
}

class Failure {
  final String message;
  final Object? cause;

  const Failure(this.message, [this.cause]);

  /// Превращает любое исключение в понятное пользователю сообщение.
  factory Failure.from(Object error) {
    if (error is AppException) return Failure(error.message, error);
    final text = error.toString().toLowerCase();
    if (text.contains('socket') ||
        text.contains('network') ||
        text.contains('connection') ||
        text.contains('unavailable') ||
        text.contains('offline')) {
      return Failure('Нет подключения к интернету', error);
    }
    if (text.contains('timeout')) {
      return Failure('Сервер долго не отвечает, попробуйте ещё раз', error);
    }
    return Failure('Что-то пошло не так. Попробуйте ещё раз', error);
  }

  @override
  String toString() => message;
}

sealed class Result<T> {
  const Result();

  /// Выполняет действие и сам ловит ошибку: вместо try/catch в каждом месте.
  static Future<Result<T>> guard<T>(Future<T> Function() action) async {
    try {
      return Ok(await action());
    } catch (e) {
      return Err(Failure.from(e));
    }
  }
}

final class Ok<T> extends Result<T> {
  final T data;
  const Ok(this.data);
}

final class Err<T> extends Result<T> {
  final Failure failure;
  const Err(this.failure);
}
