import 'package:equatable/equatable.dart';

/// Пользователь приложения. Своя модель, чтобы экраны не зависели от Firebase напрямую.
class AppUser extends Equatable {
  final String uid;
  final String email;
  final String name;

  const AppUser({required this.uid, required this.email, required this.name});

  @override
  List<Object> get props => [uid, email, name];
}
