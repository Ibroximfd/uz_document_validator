import 'package:flutter_test/flutter_test.dart';
import 'package:uz_document_validator/uz_document_validator.dart';

void main() {
  group('PassportValidator.validate', () {
    test('AA1234567 — valid', () {
      final result = PassportValidator.validate('AA1234567');
      expect(result.isValid, isTrue);
      expect(result.formattedValue, 'AA1234567');
    });

    test('aa1234567 — kichik harf ham qabul qilinadi', () {
      final result = PassportValidator.validate('aa1234567');
      expect(result.isValid, isTrue);
      expect(result.formattedValue, 'AA1234567');
    });

    test('AB9876543 — valid', () {
      expect(PassportValidator.validate('AB9876543').isValid, isTrue);
    });

    test('atrofdagi probel/tire tozalanadi', () {
      expect(PassportValidator.validate('AA-1234567').isValid, isTrue);
      expect(PassportValidator.validate('AA 1234567').isValid, isTrue);
    });

    test('A1234567 — invalid (1 harf)', () {
      expect(PassportValidator.validate('A1234567').isValid, isFalse);
    });

    test('AA123456 — invalid (6 raqam)', () {
      expect(PassportValidator.validate('AA123456').isValid, isFalse);
    });

    test('AA12345678 — invalid (8 raqam)', () {
      expect(PassportValidator.validate('AA12345678').isValid, isFalse);
    });

    test('12345678 — invalid (harf yo\'q)', () {
      expect(PassportValidator.validate('12345678').isValid, isFalse);
    });

    test('AAA123456 — invalid (3 harf)', () {
      expect(PassportValidator.validate('AAA123456').isValid, isFalse);
    });

    test('bo\'sh string — invalid', () {
      final result = PassportValidator.validate('');
      expect(result.isValid, isFalse);
      expect(result.errorMessage, contains('bo\'sh'));
    });
  });

  group('PassportValidator.format', () {
    test('valid qiymatni "AA 1234567" qilib qaytaradi', () {
      expect(PassportValidator.format('AA1234567'), 'AA 1234567');
    });

    test('invalid qiymat uchun null', () {
      expect(PassportValidator.format('XYZ'), isNull);
    });
  });

  group('PassportValidator.isValid', () {
    test('valid → true', () {
      expect(PassportValidator.isValid('AA1234567'), isTrue);
    });
    test('invalid → false', () {
      expect(PassportValidator.isValid('xxx'), isFalse);
    });
  });
}
