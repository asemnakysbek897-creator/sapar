import 'package:equatable/equatable.dart';

/// Пользователь приложения. Своя модель, чтобы экраны не зависели от Firebase напрямую.
class AppUser extends Equatable {
  final String uid;
  final String email;
  final String name;

  /// Телефон хранится в Firestore: users/{uid}.phone
  final String phone;

  const AppUser({required this.uid, required this.email, required this.name, this.phone = ''});

  AppUser copyWith({String? name, String? phone}) =>
      AppUser(uid: uid, email: email, name: name ?? this.name, phone: phone ?? this.phone);

  @override
  List<Object> get props => [uid, email, name, phone];
}
