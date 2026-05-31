import 'package:flutter/material.dart';
import 'package:flutter_mvvm_app/features/auth/domain/entities/auth_entity.dart';
import 'package:flutter_mvvm_app/features/auth/domain/entities/user_entity.dart';

class UserSessionViewModel extends ChangeNotifier {
  
  UserEntity? _user;
  UserEntity? get user => _user;

  String? _accessToken;
  String? get accessToken => _accessToken;

  String? get userId => _user?.id;
  String? get name => _user?.name;

  void updateSession(AuthEntity auth) {
    _accessToken = auth.accessToken;
    _user = auth.user;
    notifyListeners();
  }

  void clearSession() {
    _accessToken = null;
    _user = null;
    notifyListeners();
  }
}