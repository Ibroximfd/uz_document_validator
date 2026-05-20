import 'package:flutter_test/flutter_test.dart';
import 'package:uz_document_validator/uz_document_validator.dart';

void main() {
  group('PinflValidator.validate', () {
    test('haqiqiy checksum bilan valid PINFL ni qabul qiladi (male, 1900s)',
        () {
      // 3 0101 99 012 345 8
      // sum = 3*3+0*7+1*9+0*1+1*3+9*7+9*9+0*1+1*3+2*7+3*9+4*1+5*3 = 228
      // checksum = 228 % 10 = 8
      final result = PinflValidator.validate('30101990123458');
      expect(result.isValid, isTrue);
      expect(result.errorMessage, isNull);
      expect(result.formattedValue, '30101990123458');
    });

    test('haqiqiy checksum bilan valid PINFL ni qabul qiladi (female, 2000s)',
        () {
      // 2 1503 00 512 345 5
      final result = PinflValidator.validate('21503005123455');
      expect(result.isValid, isTrue);
    });

    test('male 2000s prefix bilan valid PINFL', () {
      final result = PinflValidator.validate('10101005123453');
      expect(result.isValid, isTrue);
    });

    test('atrofdagi bo\'sh joylar tozalanadi', () {
      final result = PinflValidator.validate('  30101990123458  ');
      expect(result.isValid, isTrue);
    });

    test('bo\'sh string — invalid', () {
      final result = PinflValidator.validate('');
      expect(result.isValid, isFalse);
      expect(result.errorMessage, contains('bo\'sh'));
    });

    test('14 dan kam raqam — invalid', () {
      final result = PinflValidator.validate('3010199012345');
      expect(result.isValid, isFalse);
      expect(result.errorMessage, contains('14'));
    });

    test('14 dan ko\'p raqam — invalid', () {
      final result = PinflValidator.validate('301019901234588');
      expect(result.isValid, isFalse);
      expect(result.errorMessage, contains('14'));
    });

    test('harf bo\'lsa — invalid', () {
      final result = PinflValidator.validate('3010199012345A');
      expect(result.isValid, isFalse);
      expect(result.errorMessage, contains('raqam'));
    });

    test('birinchi raqam 0 — invalid', () {
      final result = PinflValidator.validate('00101990123458');
      expect(result.isValid, isFalse);
      expect(result.errorMessage, contains('1-6'));
    });

    test('birinchi raqam 7 — invalid', () {
      final result = PinflValidator.validate('70101990123458');
      expect(result.isValid, isFalse);
      expect(result.errorMessage, contains('1-6'));
    });

    test('noto\'g\'ri checksum — invalid', () {
      final result = PinflValidator.validate('30101990123450');
      expect(result.isValid, isFalse);
      expect(result.errorMessage, contains('nazorat'));
    });

    test('noto\'g\'ri oy (13) — invalid', () {
      final result = PinflValidator.validate('30113990123458');
      expect(result.isValid, isFalse);
      expect(result.errorMessage, contains('oy'));
    });

    test('noto\'g\'ri kun (32) — invalid', () {
      final result = PinflValidator.validate('33201990123458');
      expect(result.isValid, isFalse);
      expect(result.errorMessage, contains('kun'));
    });

    test('kun 00 — invalid', () {
      final result = PinflValidator.validate('30001990123458');
      expect(result.isValid, isFalse);
      expect(result.errorMessage, contains('kun'));
    });

    test('oy 00 — invalid', () {
      final result = PinflValidator.validate('30100990123458');
      expect(result.isValid, isFalse);
      expect(result.errorMessage, contains('oy'));
    });
  });

  group('PinflValidator.parse', () {
    test('male 1900s — to\'g\'ri ma\'lumot chiqaradi', () {
      final info = PinflValidator.parse('30101990123458');
      expect(info, isNotNull);
      expect(info!.gender, 'male');
      expect(info.century, '1900s');
      expect(info.birthDate, DateTime(1999, 1, 1));
      expect(info.regionCode, 12);
    });

    test('female 2000s — to\'g\'ri ma\'lumot chiqaradi', () {
      final info = PinflValidator.parse('21503005123455');
      expect(info, isNotNull);
      expect(info!.gender, 'female');
      expect(info.century, '2000s');
      expect(info.birthDate, DateTime(2000, 3, 15));
      expect(info.regionCode, 512);
    });

    test('male 2000s — to\'g\'ri ma\'lumot chiqaradi', () {
      final info = PinflValidator.parse('10101005123453');
      expect(info, isNotNull);
      expect(info!.gender, 'male');
      expect(info.century, '2000s');
      expect(info.birthDate, DateTime(2000, 1, 1));
    });

    test('invalid PINFL uchun null qaytaradi', () {
      final info = PinflValidator.parse('00000000000000');
      expect(info, isNull);
    });
  });

  group('PinflValidator.isValid', () {
    test('valid qiymat uchun true', () {
      expect(PinflValidator.isValid('30101990123458'), isTrue);
    });
    test('invalid qiymat uchun false', () {
      expect(PinflValidator.isValid('123'), isFalse);
    });
  });
}
