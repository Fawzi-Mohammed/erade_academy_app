import 'package:equatable/equatable.dart';
import 'package:erade_academy_app/features/auth/domain/entities/auth_user.dart';

class AuthResponse extends Equatable {
  const AuthResponse({
    required this.message,
    required this.user,
    required this.token,
  });

  final String message;
  final AuthUser user;
  final String token;

  @override
  List<Object?> get props => [message, user, token];
}
