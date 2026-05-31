// test/features/auth/presentation/auth_viewmodel_test.dart
import 'package:flutter_mvvm_app/core/session/user_session_viewmodel.dart';
import 'package:flutter_mvvm_app/core/storage/local_storage_service.dart';
import 'package:flutter_mvvm_app/features/auth/domain/entities/auth_entity.dart';
import 'package:flutter_mvvm_app/features/auth/domain/usecases/get_cached_session_usecase.dart';
import 'package:flutter_mvvm_app/features/auth/domain/usecases/sign_out_usecase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:flutter_mvvm_app/core/errors/failures.dart';
import 'package:flutter_mvvm_app/features/auth/domain/entities/user_entity.dart';
import 'package:flutter_mvvm_app/features/auth/domain/usecases/sign_in_usecase.dart';
import 'package:flutter_mvvm_app/features/auth/domain/usecases/sign_up_usecase.dart';
import 'package:flutter_mvvm_app/features/auth/presentation/viewmodels/auth_viewmodel.dart';

@GenerateMocks([
  SignInUseCase,
  SignUpUseCase,
  SignOutUsecase,
  GetCachedSessionUseCase,
  LocalStorageService
])
import 'auth_viewmodel_test.mocks.dart';

void main() {
  late MockSignInUseCase mockSignIn;
  late MockSignUpUseCase mockSignUp;
  late MockSignOutUsecase mockSignOut;
  late MockGetCachedSessionUseCase mockGetCachedSession;
  late MockLocalStorageService mockLocalStrorage;
  late AuthViewModel viewModel;
  late UserSessionViewModel userVm;

  final tAuth = AuthEntity(
    user: const UserEntity(
        id: '1',
        name: 'Carlos',
        email: 'carlos@test.com',
        role: 'passenger',
        termsAccepted: true,
        emailVerified: true),
    accessToken: '',
    refreshToken: '',
    tokenType: '',
    expiresIn: 3600,
    expiresAt: DateTime(2024, 1, 1),
  );

  setUp(() {
    mockSignIn = MockSignInUseCase();
    mockSignUp = MockSignUpUseCase();
    mockLocalStrorage = MockLocalStorageService();
    mockSignOut = MockSignOutUsecase();
    mockGetCachedSession = MockGetCachedSessionUseCase();
    userVm = UserSessionViewModel();

    when(mockGetCachedSession()).thenReturn(null);
    viewModel = AuthViewModel(
        signInUseCase: mockSignIn,
        signUpUseCase: mockSignUp,
        storageService: mockLocalStrorage,
        signOutUsecase: mockSignOut,
        getCachedSessionUseCase: mockGetCachedSession,
        session: userVm,
        );
  });

  tearDown(() => {
        viewModel.dispose(),
        mockLocalStrorage.removeAllCacheData(),
      });

  group('signIn', () {
    test('status muda para loading e depois authenticated no sucesso',
        () async {
      when(mockSignIn(email: anyNamed('email'), password: anyNamed('password')))
          .thenAnswer((_) async => (info: tAuth, failure: null));

      final statuses = <AuthStatus>[];
      viewModel.addListener(() => statuses.add(viewModel.status));

      await viewModel.signIn(email: 'carlos@test.com', password: '123456');

      expect(statuses, [AuthStatus.loading, AuthStatus.authenticated]);
      expect(viewModel.currentUser, tAuth.user);
      expect(viewModel.errorMessage, isNull);
    });

    test('status muda para error quando credenciais são inválidas', () async {
      when(mockSignIn(email: anyNamed('email'), password: anyNamed('password')))
          .thenAnswer((_) async =>
              (info: null, failure: const InvalidCredentialsFailure()));

      await viewModel.signIn(email: 'carlos@test.com', password: 'errada');

      expect(viewModel.status, AuthStatus.error);
      expect(viewModel.errorMessage, isNotNull);
      expect(viewModel.currentUser, isNull);
    });

    test('isLoading é true durante a chamada', () async {
      when(mockSignIn(email: anyNamed('email'), password: anyNamed('password')))
          .thenAnswer((_) async {
        await Future.delayed(const Duration(milliseconds: 100));
        return (info: tAuth, failure: null);
      });

      bool wasLoading = false;
      viewModel.addListener(() {
        if (viewModel.isLoading) wasLoading = true;
      });

      await viewModel.signIn(email: 'carlos@test.com', password: '123456');

      expect(wasLoading, isTrue);
    });
  });

  group('signOut', () {
    test('limpa o usuário e volta para idle', () async {
      when(mockSignIn(email: anyNamed('email'), password: anyNamed('password')))
          .thenAnswer((_) async => (info: tAuth, failure: null));

      await viewModel.signIn(email: 'carlos@test.com', password: '123456');
      expect(viewModel.isAuthenticated, isTrue);

      viewModel.signOut();

      expect(viewModel.currentUser, isNull);
      expect(viewModel.status, AuthStatus.idle);
    });
  });

  group('clearError', () {
    test('limpa a mensagem de erro e volta para idle', () async {
      when(mockSignIn(email: anyNamed('email'), password: anyNamed('password')))
          .thenAnswer((_) async =>
              (info: null, failure: const InvalidCredentialsFailure()));

      await viewModel.signIn(email: 'x@x.com', password: 'errada');
      expect(viewModel.status, AuthStatus.error);

      viewModel.clearError();

      expect(viewModel.status, AuthStatus.idle);
      expect(viewModel.errorMessage, isNull);
    });
  });
}
