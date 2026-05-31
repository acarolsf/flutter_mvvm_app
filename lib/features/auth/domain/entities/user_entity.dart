// lib/features/auth/domain/entities/user_entity.dart
import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String id;
  final String name;
  final String email;
  final String? phone;
  final String? avatarUrl;
  final String? bio;
  final String? cpf;
  final String? cnpj;
  final String role;
  final bool termsAccepted;
  final bool emailVerified;

  const UserEntity({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    this.avatarUrl,
    this.bio,
    this.cpf,
    this.cnpj,
    required this.role,
    required this.termsAccepted,
    required this.emailVerified,
  });

  @override
  List<Object?> get props => [id, email, role];
}
