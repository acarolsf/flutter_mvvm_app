// lib/features/auth/data/repositories/auth_repository_impl.dart
import 'package:flutter_mvvm_app/core/errors/failures.dart';
import 'package:flutter_mvvm_app/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:flutter_mvvm_app/features/auth/data/models/user_model.dart';
import 'package:flutter_mvvm_app/features/auth/data/storage/auth_storage.dart';
import 'package:flutter_mvvm_app/features/auth/domain/entities/auth_entity.dart';
import 'package:flutter_mvvm_app/features/auth/domain/repositories/auth_repository.dart';

// Implementa o contrato do domínio — isola exceções externas e as converte em Failures
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _dataSource;
  final AuthStorage _storage;

  const AuthRepositoryImpl(this._dataSource, this._storage);

  @override
  Future<({AuthEntity? info, Failure? failure})> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final model = await _dataSource.signIn(email: email, password: password);
      await _storage.saveSession(model.toEntity());
      return (info: model.toEntity(), failure: null);
    } on Exception catch (e) {
      return (info: null, failure: _mapException(e));
    }
  }

  @override
  Future<({AuthEntity? info, Failure? failure})> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final model = await _dataSource.signUp(
        name: name,
        email: email,
        password: password,
      );
      await _storage.saveSession(model.toEntity());
      return (info: model.toEntity(), failure: null);
    } on Exception catch (e) {
      return (info: null, failure: _mapException(e));
    }
  }

  @override
  Future<void> signOut() async {
    final token = _storage.accessToken;
    if (token == null) throw Exception('no_token');
    await Future.wait([
      _dataSource.signOut(token: token),
      _storage.clearSession(),
    ]);
  }
  
  @override
  AuthEntity? get cachedSession {
    if (!_storage.hasSession || _storage.isTokenExpired) return null;

    final userData = _storage.userData;
    if (userData == null) return null;

    final userModel = UserModel.fromJson(userData);

    return AuthEntity(
      accessToken: _storage.accessToken!,
      refreshToken: _storage.refreshToken!,
      tokenType: 'bearer',
      expiresIn: 0,
      expiresAt: DateTime.fromMillisecondsSinceEpoch(_storage.expiresAt! * 1000),
      user: userModel.toEntity(),
    );
  }

  Failure _mapException(Exception e) {
    final msg = e.toString();
    if (msg.contains('invalid_credentials')) {
      return const InvalidCredentialsFailure();
    }
    if (msg.contains('email_already_in_use')) {
      return const EmailAlreadyInUseFailure();
    }
    return const ServerFailure();
  }
}
