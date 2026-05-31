// lib/features/auth/domain/repositories/auth_repository.dart
import 'package:flutter_mvvm_app/core/errors/failures.dart';
import 'package:flutter_mvvm_app/features/auth/domain/entities/auth_entity.dart';

// Contrato (interface) — depende apenas de abstrações (D do SOLID)
abstract class AuthRepository {
  Future<({AuthEntity? info, Failure? failure})> signIn({
    required String email,
    required String password,
  });

  Future<({AuthEntity? info, Failure? failure})> signUp({
    required String name,
    required String email,
    required String password,
  });

  Future<void> signOut();
  AuthEntity? get cachedSession;
}
