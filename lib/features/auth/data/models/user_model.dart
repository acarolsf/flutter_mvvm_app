// lib/features/auth/data/models/user_model.dart
import 'package:flutter_mvvm_app/features/auth/domain/entities/user_entity.dart';

// Converte dados externos (JSON/API) para a entidade de domínio
class UserModel {
  final String id;
  final String email;
  final Map<String, dynamic> userMetadata; // Para armazenar dados adicionais como name, phone, etc.
  
  const UserModel({
    required this.id,
    required this.email,
    required this.userMetadata,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String? ?? '',
      email: json['email'] as String? ?? '',
      userMetadata: json['user_metadata'] as Map<String, dynamic>? ?? {},
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'user_metadata': userMetadata,
    };
  }

  UserEntity toEntity() => UserEntity(
        id: id,
        email: email,
        name: userMetadata['name'] as String? ?? '',
        phone: userMetadata['phone'] as String?,
        avatarUrl: userMetadata['avatar_url'] as String?,
        bio: userMetadata['bio'] as String?,
        cpf: userMetadata['cpf'] as String?,
        cnpj: userMetadata['cnpj'] as String?,
        role: userMetadata['role'] as String? ?? '',
        termsAccepted: userMetadata['terms_accepted'] as bool? ?? false,
        emailVerified: userMetadata['email_verified'] as bool? ?? false,
      );
  
}
