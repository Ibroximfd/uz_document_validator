import '../models/pinfl_info.dart';
import '../models/validation_result.dart';

class PinflValidator {
  static const List<int> _weights = [3, 7, 9, 1, 3, 7, 9, 1, 3, 7, 9, 1, 3];

  /// PINFL ni to'liq tekshiradi
  static ValidationResult validate(String pinfl) {
    final cleaned = pinfl.replaceAll(RegExp(r'\s'), '');

    if (cleaned.isEmpty) {
      return const ValidationResult.invalid(
        'PINFL bo\'sh bo\'lishi mumkin emas',
      );
    }
    if (!RegExp(r'^\d+$').hasMatch(cleaned)) {
      return const ValidationResult.invalid(
        'PINFL faqat raqamlardan iborat bo\'lishi kerak',
      );
    }
    if (cleaned.length != 14) {
      return const ValidationResult.invalid(
        'PINFL 14 ta raqamdan iborat bo\'lishi kerak',
      );
    }

    final firstDigit = int.parse(cleaned[0]);
    if (firstDigit < 1 || firstDigit > 6) {
      return const ValidationResult.invalid(
        'PINFL ning birinchi raqami 1-6 oralig\'ida bo\'lishi kerak',
      );
    }

    final day = int.parse(cleaned.substring(1, 3));
    final month = int.parse(cleaned.substring(3, 5));
    if (day < 1 || day > 31) {
      return const ValidationResult.invalid(
        'PINFL dagi kun noto\'g\'ri (01-31)',
      );
    }
    if (month < 1 || month > 12) {
      return const ValidationResult.invalid(
        'PINFL dagi oy noto\'g\'ri (01-12)',
      );
    }

    int sum = 0;
    for (int i = 0; i < 13; i++) {
      sum += int.parse(cleaned[i]) * _weights[i];
    }
    final expectedChecksum = sum % 10;
    final actualChecksum = int.parse(cleaned[13]);

    if (expectedChecksum != actualChecksum) {
      return const ValidationResult.invalid(
        'PINFL nazorat raqami noto\'g\'ri',
      );
    }

    return ValidationResult.valid(formattedValue: cleaned);
  }

  /// PINFL dan ma'lumot chiqaradi (valid bo'lsa)
  static PinflInfo? parse(String pinfl) {
    final result = validate(pinfl);
    if (!result.isValid) return null;

    final cleaned = pinfl.replaceAll(RegExp(r'\s'), '');
    final firstDigit = int.parse(cleaned[0]);

    final gender = (firstDigit % 2 == 1) ? 'male' : 'female';
    final century = firstDigit <= 2
        ? '2000s'
        : firstDigit <= 4
            ? '1900s'
            : '1800s';

    final day = int.parse(cleaned.substring(1, 3));
    final month = int.parse(cleaned.substring(3, 5));
    final yearSuffix = int.parse(cleaned.substring(5, 7));
    final baseYear = century == '2000s'
        ? 2000
        : century == '1900s'
            ? 1900
            : 1800;
    final year = baseYear + yearSuffix;

    final regionCode = int.parse(cleaned.substring(7, 10));

    return PinflInfo(
      pinfl: cleaned,
      birthDate: DateTime(year, month, day),
      gender: gender,
      century: century,
      regionCode: regionCode,
    );
  }

  /// Faqat isValid bool qaytaradi
  static bool isValid(String pinfl) => validate(pinfl).isValid;
}
