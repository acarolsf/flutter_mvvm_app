import 'package:flutter_mvvm_app/features/auth/domain/entities/auth_entity.dart';
import 'package:flutter_mvvm_app/features/auth/domain/repositories/auth_repository.dart';

class GetCachedSessionUseCase {
  final AuthRepository _repository;
  const GetCachedSessionUseCase(this._repository);

  AuthEntity? call() => _repository.cachedSession;
}