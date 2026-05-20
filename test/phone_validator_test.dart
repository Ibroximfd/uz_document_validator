import 'package:flutter_test/flutter_test.dart';
import 'package:uz_document_validator/uz_document_validator.dart';

void main() {
  group('PhoneValidator.validate', () {
    test('+998901234567 — valid', () {
      final result = PhoneValidator.validate('+998901234567');
      expect(result.isValid, isTrue);
      expect(result.formattedValue, '+998901234567');
    });

    test('998901234567 — valid (+ siz)', () {
      final result = PhoneValidator.validate('998901234567');
      expect(result.isValid, isTrue);
      expect(result.formattedValue, '+998901234567');
    });

    test('901234567 — valid (faqat operator + raqam)', () {
      final result = PhoneValidator.validate('901234567');
      expect(result.isValid, isTrue);
      expect(result.formattedValue, '+998901234567');
    });

    test('0901234567 — valid (0 prefix)', () {
      final result = PhoneValidator.validate('0901234567');
      expect(result.isValid, isTrue);
    });

    test('formatlangan: +998 90 123 45 67 — valid', () {
      final result = PhoneValidator.validate('+998 90 123 45 67');
      expect(result.isValid, isTrue);
    });

    test('qavslar va tirelar bilan — valid', () {
      final result = PhoneValidator.validate('+998 (90) 123-45-67');
      expect(result.isValid, isTrue);
    });

    test('+998001234567 — invalid (noto\'g\'ri operator kodi)', () {
      final result = PhoneValidator.validate('+998001234567');
      expect(result.isValid, isFalse);
      expect(result.errorMessage, contains('operator'));
    });

    test('+99890123456 — invalid (8 raqam)', () {
      final result = PhoneValidator.validate('+99890123456');
      expect(result.isValid, isFalse);
    });

    test('+9989012345678 — invalid (10 raqam)', () {
      final result = PhoneValidator.validate('+9989012345678');
      expect(result.isValid, isFalse);
    });

    test('harf bilan — invalid', () {
      final result = PhoneValidator.validate('+99890ABC4567');
      expect(result.isValid, isFalse);
    });

    test('bo\'sh string — invalid', () {
      final result = PhoneValidator.validate('');
      expect(result.isValid, isFalse);
    });
  });

  group('PhoneValidator.getOperator', () {
    test('+998901234567 → Beeline', () {
      expect(PhoneValidator.getOperator('+998901234567'), 'Beeline');
    });
    test('+998931234567 → Humans', () {
      expect(PhoneValidator.getOperator('+998931234567'), 'Humans');
    });
    test('+998501234567 → Ucell', () {
      expect(PhoneValidator.getOperator('+998501234567'), 'Ucell');
    });
    test('+998881234567 → Mobiuz', () {
      expect(PhoneValidator.getOperator('+998881234567'), 'Mobiuz');
    });
    test('invalid raqam → null', () {
      expect(PhoneValidator.getOperator('123'), isNull);
    });
  });

  group('PhoneValidator.isValid', () {
    test('valid → true', () {
      expect(PhoneValidator.isValid('+998901234567'), isTrue);
    });
    test('invalid → false', () {
      expect(PhoneValidator.isValid('abc'), isFalse);
    });
  });
}
