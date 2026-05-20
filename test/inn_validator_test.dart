import 'package:flutter_test/flutter_test.dart';
import 'package:uz_document_validator/uz_document_validator.dart';

void main() {
  group('InnValidator.validate', () {
    test('123456789 — valid', () {
      final result = InnValidator.validate('123456789');
      expect(result.isValid, isTrue);
      expect(result.formattedValue, '123456789');
    });

    test('atrofdagi bo\'sh joylar tozalanadi', () {
      expect(InnValidator.validate(' 123456789 ').isValid, isTrue);
    });

    test('12345678 — invalid (8 ta raqam)', () {
      final result = InnValidator.validate('12345678');
      expect(result.isValid, isFalse);
      expect(result.errorMessage, contains('9'));
    });

    test('1234567890 — invalid (10 ta raqam)', () {
      final result = InnValidator.validate('1234567890');
      expect(result.isValid, isFalse);
      expect(result.errorMessage, contains('9'));
    });

    test('harf bo\'lsa — invalid', () {
      final result = InnValidator.validate('12345678A');
      expect(result.isValid, isFalse);
      expect(result.errorMessage, contains('raqam'));
    });

    test('bo\'sh string — invalid', () {
      final result = InnValidator.validate('');
      expect(result.isValid, isFalse);
      expect(result.errorMessage, contains('bo\'sh'));
    });
  });

  group('InnValidator.isValid', () {
    test('valid → true', () {
      expect(InnValidator.isValid('200123456'), isTrue);
    });
    test('invalid → false', () {
      expect(InnValidator.isValid('123'), isFalse);
    });
  });
}
