import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/auth/auth_cubit.dart';
import '../bloc/auth/auth_state.dart';
import '../bloc/settings/settings_cubit.dart';
import '../bloc/settings/settings_state.dart';
import '../services/push_service.dart';
import '../utils/l10n.dart';
import '../utils/service_locator.dart';
import '../utils/validators.dart';

/// Вкладка «Профиль»: данные пользователя, тема и выход.
/// Язык приложения (kk/ru/en) тоже выбирается здесь.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _confirmSignOut(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.logoutQuestion),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: Text(context.l10n.cancel)),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: Text(context.l10n.logout)),
        ],
      ),
    );
    if (ok == true && context.mounted) {
      await context.read<AuthCubit>().signOut();
    }
  }

  /// Диалог «Изменить имя»: поле с проверкой и кнопка «Сохранить».
  Future<void> _editName(BuildContext context, String current) async {
    final controller = TextEditingController(text: current);
    final formKey = GlobalKey<FormState>();
    final newName = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.l10n.editName),
        content: Form(
          key: formKey,
          child: TextFormField(
            controller: controller,
            autofocus: true,
            textCapitalization: TextCapitalization.words,
            decoration: InputDecoration(labelText: context.l10n.nameLabel, prefixIcon: const Icon(Icons.person_outline)),
            validator: Validators.name,
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext), child: Text(context.l10n.cancel)),
          FilledButton(
            onPressed: () {
              if (formKey.currentState!.validate()) Navigator.pop(dialogContext, controller.text.trim());
            },
            child: Text(context.l10n.save),
          ),
        ],
      ),
    );
    controller.dispose();
    if (newName != null && newName != current && context.mounted) {
      await context.read<AuthCubit>().updateName(newName, context.l10n.nameUpdated);
    }
  }

  /// Диалог «Изменить телефон» — второе редактируемое поле профиля.
  Future<void> _editPhone(BuildContext context, String current) async {
    final controller = TextEditingController(text: current.isEmpty ? '+7 ' : current);
    final formKey = GlobalKey<FormState>();
    final phone = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.l10n.editPhone),
        content: Form(
          key: formKey,
          child: TextFormField(
            controller: controller,
            autofocus: true,
            keyboardType: TextInputType.phone,
            decoration: InputDecoration(labelText: context.l10n.phoneLabel, prefixIcon: const Icon(Icons.phone_outlined)),
            validator: Validators.phone,
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext), child: Text(context.l10n.cancel)),
          FilledButton(
            onPressed: () {
              if (formKey.currentState!.validate()) Navigator.pop(dialogContext, controller.text.trim());
            },
            child: Text(context.l10n.save),
          ),
        ],
      ),
    );
    controller.dispose();
    if (phone != null && phone != current && context.mounted) {
      await context.read<AuthCubit>().updatePhone(phone, context.l10n.phoneUpdated);
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = context.select((AuthCubit c) => c.state.user);
    final scheme = Theme.of(context).colorScheme;
    final name = (user?.name.isNotEmpty ?? false) ? user!.name : context.l10n.traveler;

    return BlocListener<AuthCubit, AuthState>(
      listenWhen: (a, b) => b.info != null || b.error != null,
      listener: (context, state) => ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(state.info ?? state.error!))),
      child: Scaffold(
      appBar: AppBar(title: Text(context.l10n.tabProfile)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(
            color: scheme.primaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 32,
                    backgroundColor: scheme.primary,
                    child: Text(name.characters.first.toUpperCase(),
                        style: TextStyle(fontSize: 28, color: scheme.onPrimary, fontWeight: FontWeight.w800)),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(name,
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
                        Text(user?.email ?? '', style: Theme.of(context).textTheme.bodyMedium),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: context.l10n.editName,
                    icon: const Icon(Icons.edit_rounded),
                    onPressed: () => _editName(context, user?.name ?? ''),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.phone_outlined),
              title: Text(context.l10n.phoneLabel),
              subtitle: Text((user?.phone.isNotEmpty ?? false) ? user!.phone : context.l10n.phoneEmpty),
              trailing: const Icon(Icons.edit_rounded),
              onTap: () => _editPhone(context, user?.phone ?? ''),
            ),
          ),
          const SizedBox(height: 28),
          Text(context.l10n.themeTitle, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          BlocBuilder<SettingsCubit, SettingsState>(
            builder: (context, state) => SegmentedButton<ThemeMode>(
              segments: [
                ButtonSegment(value: ThemeMode.light, icon: const Icon(Icons.light_mode), label: Text(context.l10n.themeLight)),
                ButtonSegment(value: ThemeMode.system, icon: const Icon(Icons.phone_android), label: Text(context.l10n.themeAuto)),
                ButtonSegment(value: ThemeMode.dark, icon: const Icon(Icons.dark_mode), label: Text(context.l10n.themeDark)),
              ],
              selected: {state.themeMode},
              onSelectionChanged: (s) => context.read<SettingsCubit>().setThemeMode(s.first),
            ),
          ),
          const SizedBox(height: 28),
          // Язык приложения — сохраняется в SharedPreferences
          Text(context.l10n.languageTitle, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          BlocBuilder<SettingsCubit, SettingsState>(
            buildWhen: (a, b) => a.locale != b.locale,
            builder: (context, state) => SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'kk', label: Text('🇰🇿 Қазақша')),
                ButtonSegment(value: 'ru', label: Text('🇷🇺 Русский')),
                ButtonSegment(value: 'en', label: Text('🇬🇧 English')),
              ],
              selected: {state.locale.languageCode},
              onSelectionChanged: (s) => context.read<SettingsCubit>().setLocale(Locale(s.first)),
            ),
          ),
          const SizedBox(height: 20),
          // Push-уведомления: статус и токен для тестовой отправки из Firebase Console
          Builder(builder: (context) {
            final push = sl<PushService>();
            return Card(
              child: ListTile(
                leading: Icon(push.enabled ? Icons.notifications_active : Icons.notifications_off,
                    color: push.enabled ? scheme.primary : scheme.outline),
                title: Text(context.l10n.notifications),
                subtitle: Text(push.enabled ? context.l10n.notifOn : context.l10n.notifOff),
                trailing: push.token == null
                    ? null
                    : IconButton(
                        tooltip: context.l10n.copyToken,
                        icon: const Icon(Icons.copy),
                        onPressed: () async {
                          await Clipboard.setData(ClipboardData(text: push.token!));
                          if (context.mounted) {
                            ScaffoldMessenger.of(context)
                                .showSnackBar(SnackBar(content: Text(context.l10n.tokenCopied)));
                          }
                        },
                      ),
              ),
            );
          }),
          const SizedBox(height: 32),
          BlocBuilder<AuthCubit, AuthState>(
            builder: (context, state) => OutlinedButton.icon(
              onPressed: () => _confirmSignOut(context),
              icon: const Icon(Icons.logout),
              label: Text(context.l10n.logoutButton),
              style: OutlinedButton.styleFrom(
                foregroundColor: scheme.error,
                minimumSize: const Size.fromHeight(52),
              ),
            ),
          ),
        ],
      ),
    ),
    );
  }
}
