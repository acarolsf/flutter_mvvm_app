// test/core/utils/validators_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_mvvm_app/core/utils/validators.dart';

void main() {
  group('Validators.email', () {
    test('retorna null para e-mail válido', () {
      expect(Validators.email('user@example.com'), isNull);
    });

    test('retorna erro para e-mail vazio', () {
      expect(Validators.email(''), isNotNull);
    });

    test('retorna erro para e-mail sem @', () {
      expect(Validators.email('invalido.com'), isNotNull);
    });
  });

  group('Validators.password', () {
    test('retorna null para senha com 6+ caracteres', () {
      expect(Validators.password('abc123'), isNull);
    });

    test('retorna erro para senha com menos de 6 caracteres', () {
      expect(Validators.password('abc'), isNotNull);
    });

    test('retorna erro para senha vazia', () {
      expect(Validators.password(''), isNotNull);
    });
  });

  group('Validators.confirmPassword', () {
    test('retorna null quando as senhas coincidem', () {
      expect(Validators.confirmPassword('abc123', 'abc123'), isNull);
    });

    test('retorna erro quando as senhas diferem', () {
      expect(Validators.confirmPassword('abc123', 'diferente'), isNotNull);
    });
  });
}
