// lib/features/auth/presentation/viewmodels/auth_viewmodel.dart
import 'package:flutter/foundation.dart';
import 'package:flutter_mvvm_app/core/session/user_session_viewmodel.dart';
import 'package:flutter_mvvm_app/core/storage/local_storage_service.dart';
import 'package:flutter_mvvm_app/features/auth/domain/entities/auth_entity.dart';
import 'package:flutter_mvvm_app/features/auth/domain/entities/user_entity.dart';
import 'package:flutter_mvvm_app/features/auth/domain/usecases/get_cached_session_usecase.dart';
import 'package:flutter_mvvm_app/features/auth/domain/usecases/sign_in_usecase.dart';
import 'package:flutter_mvvm_app/features/auth/domain/usecases/sign_out_usecase.dart';
import 'package:flutter_mvvm_app/features/auth/domain/usecases/sign_up_usecase.dart';

enum AuthStatus { idle, loading, authenticated, error }

// ViewModel: única responsabilidade é gerenciar o estado da UI de autenticação
class AuthViewModel extends ChangeNotifier {
  final SignInUseCase _signInUseCase;
  final SignUpUseCase _signUpUseCase;
  final SignOutUsecase _signOutUsecase;
  final GetCachedSessionUseCase _getCachedSessionUseCase;
  final UserSessionViewModel _session;

  AuthViewModel({
    required StorageService storageService,
    required SignInUseCase signInUseCase,
    required SignUpUseCase signUpUseCase,
    required SignOutUsecase signOutUsecase,
    required GetCachedSessionUseCase getCachedSessionUseCase,
    required UserSessionViewModel session,
  })  : _signInUseCase = signInUseCase,
        _signUpUseCase = signUpUseCase,
        _signOutUsecase = signOutUsecase,
        _getCachedSessionUseCase = getCachedSessionUseCase,
        _session = session {
    _restoreSession();
  }

  AuthStatus _status = AuthStatus.idle;
  UserEntity? _currentUser;
  String? _errorMessage;

  AuthStatus get status => _status;
  UserSessionViewModel get session => _session;
  UserEntity? get currentUser => _currentUser;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _status == AuthStatus.loading;
  bool get isAuthenticated => _status == AuthStatus.authenticated;

  void _restoreSession() {
    final cached = _getCachedSessionUseCase();
    if (cached != null) {
      _session.updateSession(cached);
      _setAuthenticated(cached);
    }
  }

  Future<void> signIn({required String email, required String password}) async {
    _setLoading();

    final result = await _signInUseCase(email: email, password: password);

    if (result.failure != null) {
      _setError(result.failure!.message);
    }

    if (result.info != null) {
      final authData = result.info!;
      _setAuthenticated(authData);
    }
  }

  Future<void> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    _setLoading();

    final result =
        await _signUpUseCase(name: name, email: email, password: password);

    if (result.failure != null) {
      _setError(result.failure!.message);
    }

    if (result.info != null) {
      final authData = result.info!;
      _setAuthenticated(authData);
    }
  }

  Future<void> signOut() async {
    _setLoading();
    _session.clearSession();
    _currentUser = null;
    _status = AuthStatus.idle;
    await _signOutUsecase();
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    _status = AuthStatus.idle;
    notifyListeners();
  }

  // --- Helpers privados ---

  void _setLoading() {
    _status = AuthStatus.loading;
    _errorMessage = null;
    notifyListeners();
  }

  void _setError(String message) {
    _status = AuthStatus.error;
    _errorMessage = message;
    notifyListeners();
  }

  void _setAuthenticated(AuthEntity authData) {
    _status = AuthStatus.authenticated;
    _session.updateSession(authData);
    _currentUser = authData.user;
    _errorMessage = null;
    notifyListeners();
  }
}
