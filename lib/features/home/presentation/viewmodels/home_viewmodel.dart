// lib/features/home/presentation/viewmodels/home_viewmodel.dart
import 'package:flutter/foundation.dart';
import 'package:flutter_mvvm_app/core/session/user_session_viewmodel.dart';
import 'package:flutter_mvvm_app/features/auth/domain/entities/user_entity.dart';
import 'package:flutter_mvvm_app/features/auth/presentation/viewmodels/auth_viewmodel.dart';

// ViewModel separado — cada tela tem sua própria responsabilidade
class HomeViewModel extends ChangeNotifier {
  final AuthViewModel authVm;
  final UserSessionViewModel userSessionVm;

  UserEntity? get user => userSessionVm.user;

  HomeViewModel({required this.authVm, required this.userSessionVm});

  String get greeting {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Bom dia';
    if (hour < 18) return 'Boa tarde';
    return 'Boa noite';
  }

  String get displayName => user?.name.split(' ').first ?? '';


  Future<void> signOut() async {
    await authVm.signOut();
  }
}
