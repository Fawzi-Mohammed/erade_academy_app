import 'package:equatable/equatable.dart';
import 'package:erade_academy_app/features/auth/domain/entities/auth_user.dart';

enum AuthRequestStatus { initial, loading, success, failure }

class AuthState extends Equatable {
  const AuthState({
    this.status = AuthRequestStatus.initial,
    this.message = '',
    this.user,
    this.token = '',
  });

  final AuthRequestStatus status;
  final String message;
  final AuthUser? user;
  final String token;

  AuthState copyWith({
    AuthRequestStatus? status,
    String? message,
    AuthUser? user,
    String? token,
    bool clearUser = false,
  }) {
    return AuthState(
      status: status ?? this.status,
      message: message ?? this.message,
      user: clearUser ? null : (user ?? this.user),
      token: token ?? this.token,
    );
  }

  @override
  List<Object?> get props => [status, message, user, token];
}
