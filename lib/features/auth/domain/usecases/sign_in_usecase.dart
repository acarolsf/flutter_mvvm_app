// lib/features/auth/domain/usecases/sign_in_usecase.dart
import 'package:flutter_mvvm_app/core/errors/failures.dart';
import 'package:flutter_mvvm_app/features/auth/domain/entities/auth_entity.dart';
import 'package:flutter_mvvm_app/features/auth/domain/repositories/auth_repository.dart';

// Single Responsibility: só cuida do caso de uso de login
class SignInUseCase {
  final AuthRepository _repository;

  const SignInUseCase(this._repository);

  Future<({AuthEntity? info, Failure? failure})> call({
    required String email,
    required String password,
  }) {
    return _repository.signIn(email: email, password: password);
  }
}
