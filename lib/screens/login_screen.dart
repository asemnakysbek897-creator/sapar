import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../bloc/auth/auth_cubit.dart';
import '../bloc/auth/auth_state.dart';
import '../utils/constants.dart';
import '../utils/validators.dart';
import '../widgets/auth_header.dart';
import '../widgets/loading_button.dart';
import '../widgets/password_field.dart';

/// Экран входа по email и паролю (Firebase Authentication).
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (_formKey.currentState!.validate()) {
      context.read<AuthCubit>().signIn(_email.text, _password.text);
    }
  }

  void _forgotPassword() {
    final error = Validators.email(_email.text);
    if (error != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Введите email, чтобы восстановить пароль')));
      return;
    }
    context.read<AuthCubit>().resetPassword(_email.text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<AuthCubit, AuthState>(
        // Listener — одноразовые действия: показать ошибку или подсказку
        listenWhen: (prev, next) => next.error != null || next.info != null,
        listener: (context, state) {
          final text = state.error ?? state.info!;
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(SnackBar(
              content: Text(text),
              backgroundColor: state.error != null ? Theme.of(context).colorScheme.error : null,
            ));
        },
        builder: (context, state) => SingleChildScrollView(
          child: Column(
            children: [
              const AuthHeader(title: 'С возвращением!', subtitle: 'Войдите, чтобы продолжить путешествие'),
              Padding(
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      TextFormField(
                        controller: _email,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        autofillHints: const [AutofillHints.email],
                        validator: Validators.email,
                        decoration: const InputDecoration(
                          labelText: 'Email',
                          prefixIcon: Icon(Icons.alternate_email),
                        ),
                      ),
                      const SizedBox(height: 14),
                      PasswordField(
                        controller: _password,
                        validator: Validators.password,
                        onSubmitted: _submit,
                      ),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: state.isLoading ? null : _forgotPassword,
                          child: const Text('Забыли пароль?'),
                        ),
                      ),
                      const SizedBox(height: 8),
                      LoadingButton(label: 'Войти', isLoading: state.isLoading, onPressed: _submit),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text('Нет аккаунта?'),
                          TextButton(
                            onPressed: () => context.push(AppRoutes.register),
                            child: const Text('Зарегистрироваться'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
