import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:sapar/bloc/settings/settings_cubit.dart';
import 'package:sapar/repositories/settings_repository.dart';
import 'package:sapar/utils/result.dart';
import 'package:sapar/utils/service_locator.dart';
import 'package:sapar/utils/validators.dart';
import 'package:sapar/widgets/empty_state.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await setupDependencies();
  });

  test('Тема сохраняется и восстанавливается', () async {
    await sl<SettingsCubit>().setThemeMode(ThemeMode.dark);
    expect(sl<SettingsRepository>().loadThemeMode(), ThemeMode.dark);
  });

  test('Онбординг отмечается как пройденный', () async {
    expect(sl<SettingsRepository>().onboardingSeen, isFalse);
    await sl<SettingsCubit>().completeOnboarding();
    expect(sl<SettingsRepository>().onboardingSeen, isTrue);
  });

  test('Result.guard превращает исключение в понятную ошибку', () async {
    final result = await Result.guard<int>(() async => throw Exception('SocketException'));
    expect(result, isA<Err<int>>());
    expect((result as Err<int>).failure.message, 'Нет подключения к интернету');
  });

  testWidgets('EmptyState показывает заголовок и текст', (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(
        body: EmptyState(icon: Icons.info, title: 'Пусто', message: 'Нет данных'),
      ),
    ));
    expect(find.text('Пусто'), findsOneWidget);
    expect(find.text('Нет данных'), findsOneWidget);
  });

  test('Проверка email и пароля', () {
    expect(Validators.email(''), 'Введите email');
    expect(Validators.email('asem@'), 'Некорректный email');
    expect(Validators.email('asem@mail.kz'), isNull);
    expect(Validators.password('123'), 'Минимум 6 символов');
    expect(Validators.password('123456'), isNull);
  });
}
