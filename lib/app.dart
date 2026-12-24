import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'bloc/auth/auth_cubit.dart';
import 'bloc/settings/settings_cubit.dart';
import 'bloc/settings/settings_state.dart';
import 'l10n/app_localizations.dart';
import 'services/push_service.dart';
import 'utils/app_theme.dart';
import 'utils/service_locator.dart';
import 'widgets/push_listener.dart';

/// Корневой виджет. Cubit-ы доступны всему приложению через MultiBlocProvider.
class SaparApp extends StatelessWidget {
  const SaparApp({super.key});

  /// Через этот ключ показываем push-уведомления поверх любого экрана.
  static final messengerKey = GlobalKey<ScaffoldMessengerState>();

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: sl<SettingsCubit>()),
        BlocProvider.value(value: sl<AuthCubit>()),
      ],
      child: BlocBuilder<SettingsCubit, SettingsState>(
        buildWhen: (prev, next) => prev.themeMode != next.themeMode || prev.locale != next.locale,
        builder: (context, state) => MaterialApp.router(
          onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
          // 3 языка: қазақша, русский, English
          locale: state.locale,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          scaffoldMessengerKey: messengerKey,
          builder: (context, child) => PushListener(
            push: sl<PushService>(),
            router: sl<GoRouter>(),
            messengerKey: messengerKey,
            child: child ?? const SizedBox.shrink(),
          ),
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: state.themeMode,
          routerConfig: sl<GoRouter>(),
        ),
      ),
    );
  }
}
