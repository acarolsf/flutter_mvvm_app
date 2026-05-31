import 'package:equatable/equatable.dart';
import 'package:flutter_mvvm_app/features/auth/domain/entities/user_entity.dart';

class AuthEntity extends Equatable {
  final String accessToken;
  final String refreshToken;
  final String tokenType;
  final int expiresIn;
  final DateTime expiresAt;
  final UserEntity user;

  const AuthEntity({
    required this.accessToken,
    required this.refreshToken,
    required this.tokenType,
    required this.expiresIn,
    required this.expiresAt,
    required this.user,
  });

  bool get isTokenExpired => DateTime.now().isAfter(expiresAt);

  @override
  List<Object?> get props => [
        accessToken,
        refreshToken,
        tokenType,
        expiresIn,
        expiresAt,
        user,
      ];
}