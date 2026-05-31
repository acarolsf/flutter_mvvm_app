// test/features/home/presentation/home_viewmodel_test.dart
import 'package:flutter_mvvm_app/core/session/user_session_viewmodel.dart';
import 'package:flutter_mvvm_app/core/storage/local_storage_service.dart';
import 'package:flutter_mvvm_app/features/auth/domain/entities/auth_entity.dart';
import 'package:flutter_mvvm_app/features/auth/domain/usecases/get_cached_session_usecase.dart';
import 'package:flutter_mvvm_app/features/auth/domain/usecases/sign_in_usecase.dart';
import 'package:flutter_mvvm_app/features/auth/domain/usecases/sign_out_usecase.dart';
import 'package:flutter_mvvm_app/features/auth/domain/usecases/sign_up_usecase.dart';
import 'package:flutter_mvvm_app/features/auth/presentation/viewmodels/auth_viewmodel.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_mvvm_app/features/auth/domain/entities/user_entity.dart';
import 'package:flutter_mvvm_app/features/home/presentation/viewmodels/home_viewmodel.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

@GenerateMocks([
  SignInUseCase,
  SignUpUseCase,
  SignOutUsecase,
  GetCachedSessionUseCase,
  LocalStorageService
])
import 'home_viewmodel_test.mocks.dart';

void main() {
  late MockSignInUseCase mockSignIn;
  late MockSignUpUseCase mockSignUp;
  late MockSignOutUsecase mockSignOut;
  late MockGetCachedSessionUseCase mockGetCachedSession;
  late MockLocalStorageService mockLocalStrorage;

  final tUser = AuthEntity(
      accessToken: 'access-token-test',
      refreshToken: 'refresh-token-test',
      tokenType: 'bearer',
      expiresIn: 0,
      expiresAt: DateTime(2024, 1, 1),
      user: const UserEntity(
          id: 'u1',
          name: 'Beatriz Lima',
          email: 'bea@test.com',
          role: 'passenger',
          termsAccepted: true,
          emailVerified: false));

  late AuthViewModel authviewModel;
  late UserSessionViewModel userVm;
  late HomeViewModel homeViewModel;

  setUp(() {
    mockSignIn = MockSignInUseCase();
    mockSignUp = MockSignUpUseCase();
    mockLocalStrorage = MockLocalStorageService();
    mockSignOut = MockSignOutUsecase();
    mockGetCachedSession = MockGetCachedSessionUseCase();
    userVm = UserSessionViewModel();

    when(mockGetCachedSession()).thenReturn(tUser );

    authviewModel = AuthViewModel(
      signInUseCase: mockSignIn,
      signUpUseCase: mockSignUp,
      storageService: mockLocalStrorage,
      signOutUsecase: mockSignOut,
      getCachedSessionUseCase: mockGetCachedSession,
      session: userVm,
    );

    homeViewModel = HomeViewModel(authVm: authviewModel, userSessionVm: userVm);
  });
  tearDown(() => {
        homeViewModel.dispose(),
        authviewModel.dispose(),
        userVm.dispose(),
      });

  test('displayName retorna apenas o primeiro nome', () {
    expect(homeViewModel.displayName, 'Beatriz');
  });

  test('greeting não está vazio', () {
    expect(homeViewModel.greeting, isNotEmpty);
    expect(
      ['Bom dia', 'Boa tarde', 'Boa noite'],
      contains(homeViewModel.greeting),
    );
  });

  test('user é o mesmo injetado', () {
    expect(homeViewModel.user, tUser.user);
  });
}
