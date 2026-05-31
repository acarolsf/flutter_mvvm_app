import 'dart:convert';

import 'package:flutter_mvvm_app/core/storage/local_storage_service.dart';
import 'package:flutter_mvvm_app/core/storage/storage_enuns.dart';
import 'package:flutter_mvvm_app/features/auth/data/models/user_model.dart';
import 'package:flutter_mvvm_app/features/auth/domain/entities/auth_entity.dart';

class AuthStorage {

  final LocalStorageService _storage;

  AuthStorage(this._storage);

  Future<void> saveSession(AuthEntity auth) async {
    await _storage.saveValue(auth.accessToken, LocalStorageKey.accessToken);
    await _storage.saveValue(auth.refreshToken, LocalStorageKey.refreshToken);
    await _storage.saveValue(auth.expiresAt.millisecondsSinceEpoch, LocalStorageKey.tokenExpiry);
    await _storage.saveValue(auth.user.id, LocalStorageKey.userId);

    final userModel = UserModel(email: auth.user.email, id: auth.user.id, userMetadata: {
      'name': auth.user.name,
      'phone': auth.user.phone,
      'avatar_url': auth.user.avatarUrl,
      'bio': auth.user.bio,
      'cpf': auth.user.cpf,
      'cnpj': auth.user.cnpj,
      'role': auth.user.role,
      'terms_accepted': auth.user.termsAccepted,
      'email_verified': auth.user.emailVerified,
    });
    await _storage.saveValue(jsonEncode(userModel.toJson()), LocalStorageKey.userData);
  }

  Future<void> clearSession() async {
    await _storage.removeAllCacheData();
  }

  String? get accessToken => _storage.getValueFrom(LocalStorageKey.accessToken) as String?;

  String? get refreshToken => _storage.getValueFrom(LocalStorageKey.refreshToken) as String?;

  int? get expiresAt => _storage.getValueFrom(LocalStorageKey.tokenExpiry) as int?;

  String? get userId => _storage.getValueFrom(LocalStorageKey.userId) as String?;

  Map<String, dynamic>? get userData {
    final raw = _storage.getValueFrom(LocalStorageKey.userData) as String?;
    if (raw == null) return null;
    return jsonDecode(raw) as Map<String, dynamic>;
  }

  bool get hasSession => accessToken != null && userId != null;

  bool get isTokenExpired {
    final expiry = expiresAt;
    if (expiry == null) return true;
    return DateTime.now().isAfter(DateTime.fromMillisecondsSinceEpoch(expiry * 1000));
  }
}