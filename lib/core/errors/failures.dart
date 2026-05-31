// lib/core/errors/failures.dart

abstract class Failure {
  final String message;
  const Failure(this.message);
}

class InvalidCredentialsFailure extends Failure {
  const InvalidCredentialsFailure() : super('E-mail ou senha inválidos.');
}

class EmailAlreadyInUseFailure extends Failure {
  const EmailAlreadyInUseFailure() : super('E-mail já cadastrado.');
}

class WeakPasswordFailure extends Failure {
  const WeakPasswordFailure() : super('A senha deve ter ao menos 6 caracteres.');
}

class ServerFailure extends Failure {
  const ServerFailure([super.message = 'Erro no servidor. Tente novamente.']);
}
