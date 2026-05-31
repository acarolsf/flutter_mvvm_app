import 'package:flutter_mvvm_app/features/auth/data/models/user_model.dart';
import 'package:flutter_mvvm_app/features/auth/domain/entities/auth_entity.dart';

class AuthModel {
  final String accessToken;
  final String refreshToken;
  final String tokenType;
  final int expiresIn;
  final int expiresAt;
  final UserModel user;

  const AuthModel({
    required this.accessToken,
    required this.refreshToken,
    required this.tokenType,
    required this.expiresIn,
    required this.expiresAt,
    required this.user,
  });

  factory AuthModel.fromJson(Map<String, dynamic> json) => AuthModel(
        accessToken: json['access_token'] as String,
        refreshToken: json['refresh_token'] as String,
        tokenType: json['token_type'] as String,
        expiresIn: json['expires_in'] as int,
        expiresAt: json['expires_at'] as int,
        user: UserModel.fromJson(json['user'] as Map<String, dynamic>), // Supondo que o JSON tenha os dados do usuário
      );

  AuthEntity toEntity() => AuthEntity(
        accessToken: accessToken,
        refreshToken: refreshToken,
        tokenType: tokenType,
        expiresIn: expiresIn,
        expiresAt: DateTime.fromMillisecondsSinceEpoch(expiresAt * 1000), // Convertendo para DateTime
        user: user.toEntity(),
      );
}