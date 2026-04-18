import 'package:equatable/equatable.dart';

class AuthUser extends Equatable {
  const AuthUser({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
    required this.phoneNumber,
    required this.academicStatus,
  });

  final int id;
  final String name;
  final String username;
  final String email;
  final String phoneNumber;
  final String academicStatus;

  @override
  List<Object?> get props => [
    id,
    name,
    username,
    email,
    phoneNumber,
    academicStatus,
  ];
}
