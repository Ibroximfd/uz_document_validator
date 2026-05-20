import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uz_document_validator/uz_document_validator.dart';

TextEditingValue _v(String text) => TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );

void main() {
  group('UzPhoneFormatter', () {
    final formatter = UzPhoneFormatter();

    test('bo\'sh kiritish — bo\'sh chiqadi', () {
      final result = formatter.formatEditUpdate(_v(''), _v(''));
      expect(result.text, '');
    });

    test('9 raqamni "+998 90 123 45 67" formatiga keltiradi', () {
      final result = formatter.formatEditUpdate(_v(''), _v('901234567'));
      expect(result.text, '+998 90 123 45 67');
    });

    test('faqat raqamlarni saqlaydi', () {
      final result = formatter.formatEditUpdate(_v(''), _v('90abc1234567'));
      expect(result.text, '+998 90 123 45 67');
    });

    test('9 dan ortiq raqam qisqartiriladi', () {
      final result = formatter.formatEditUpdate(_v(''), _v('9012345678999'));
      expect(result.text, '+998 90 123 45 67');
    });
  });

  group('PinflFormatter', () {
    final formatter = PinflFormatter();

    test('faqat raqamlarni qabul qiladi', () {
      final result = formatter.formatEditUpdate(_v(''), _v('301a01b990123458'));
      expect(result.text, '30101990123458');
    });

    test('14 dan ortiq raqam qisqartiriladi', () {
      final result =
          formatter.formatEditUpdate(_v(''), _v('3010199012345899999'));
      expect(result.text, '30101990123458');
    });
  });

  group('PassportFormatter', () {
    final formatter = PassportFormatter();

    test('2 ta harf keyin "AA"', () {
      final result = formatter.formatEditUpdate(_v(''), _v('aa'));
      expect(result.text, 'AA');
    });

    test('2 harf + raqamlar → "AA 1234567"', () {
      final result = formatter.formatEditUpdate(_v(''), _v('aa1234567'));
      expect(result.text, 'AA 1234567');
    });

    test('7 dan ortiq raqamni qisqartiradi', () {
      final result = formatter.formatEditUpdate(_v(''), _v('aa12345678999'));
      expect(result.text, 'AA 1234567');
    });

    test('begona belgilarni olib tashlaydi', () {
      final result = formatter.formatEditUpdate(_v(''), _v('aa-12_34/567'));
      expect(result.text, 'AA 1234567');
    });
  });
}
