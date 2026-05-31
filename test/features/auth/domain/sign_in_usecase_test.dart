// test/features/auth/domain/sign_in_usecase_test.dart
import 'package:flutter_mvvm_app/features/auth/domain/entities/auth_entity.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:flutter_mvvm_app/core/errors/failures.dart';
import 'package:flutter_mvvm_app/features/auth/domain/entities/user_entity.dart';
import 'package:flutter_mvvm_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_mvvm_app/features/auth/domain/usecases/sign_in_usecase.dart';
import 'package:flutter_mvvm_app/features/auth/domain/usecases/sign_up_usecase.dart';

@GenerateMocks([AuthRepository])
import 'sign_in_usecase_test.mocks.dart';

void main() {
  late MockAuthRepository mockRepo;
  late SignInUseCase signInUseCase;
  late SignUpUseCase signUpUseCase;

  final tAuth = AuthEntity(
    user: const UserEntity(
        id: '1',
        name: 'Ana Silva',
        email: 'ana@test.com',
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
    mockRepo = MockAuthRepository();
    signInUseCase = SignInUseCase(mockRepo);
    signUpUseCase = SignUpUseCase(mockRepo);
  });

  group('SignInUseCase', () {
    test('retorna usuário quando credenciais são válidas', () async {
      when(mockRepo.signIn(
              email: anyNamed('email'), password: anyNamed('password')))
          .thenAnswer((_) async => (info: tAuth, failure: null));

      final result =
          await signInUseCase(email: 'ana@test.com', password: '123456');

      expect(result.info, tAuth);
      expect(result.failure, isNull);
      verify(mockRepo.signIn(email: 'ana@test.com', password: '123456'))
          .called(1);
    });

    test('retorna InvalidCredentialsFailure quando a senha está errada',
        () async {
      when(mockRepo.signIn(
              email: anyNamed('email'), password: anyNamed('password')))
          .thenAnswer((_) async =>
              (info: null, failure: const InvalidCredentialsFailure()));

      final result =
          await signInUseCase(email: 'ana@test.com', password: 'errada');

      expect(result.info, isNull);
      expect(result.failure, isA<InvalidCredentialsFailure>());
    });
  });

  group('SignUpUseCase', () {
    test('retorna usuário após cadastro bem-sucedido', () async {
      when(mockRepo.signUp(
        name: anyNamed('name'),
        email: anyNamed('email'),
        password: anyNamed('password'),
      )).thenAnswer((_) async => (info: tAuth, failure: null));

      final result = await signUpUseCase(
        name: 'Ana Silva',
        email: 'ana@test.com',
        password: '123456',
      );

      expect(result.info, tAuth);
      expect(result.failure, isNull);
    });

    test('retorna EmailAlreadyInUseFailure quando e-mail já existe', () async {
      when(mockRepo.signUp(
        name: anyNamed('name'),
        email: anyNamed('email'),
        password: anyNamed('password'),
      )).thenAnswer(
          (_) async => (info: null, failure: const EmailAlreadyInUseFailure()));

      final result = await signUpUseCase(
        name: 'Ana Silva',
        email: 'ana@test.com',
        password: '123456',
      );

      expect(result.failure, isA<EmailAlreadyInUseFailure>());
    });
  });
}
