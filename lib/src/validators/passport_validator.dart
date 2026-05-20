import '../models/validation_result.dart';

class PassportValidator {
  /// Format: 2 lotin harfi (A-Z) + 7 raqam
  /// Misol: AA1234567, AB9876543
  static final RegExp _passportRegex = RegExp(r'^[A-Z]{2}\d{7}$');

  static ValidationResult validate(String passport) {
    if (passport.isEmpty) {
      return const ValidationResult.invalid(
        'Pasport raqami bo\'sh bo\'lishi mumkin emas',
      );
    }

    final cleaned = passport.replaceAll(RegExp(r'[\s\-]'), '').toUpperCase();

    if (!_passportRegex.hasMatch(cleaned)) {
      return const ValidationResult.invalid(
        'Pasport formati noto\'g\'ri. To\'g\'ri format: AA1234567 (2 harf + 7 raqam)',
      );
    }

    return ValidationResult.valid(formattedValue: cleaned);
  }

  static bool isValid(String passport) => validate(passport).isValid;

  /// Formatlangan ko'rinish: "AA 1234567"
  static String? format(String passport) {
    final result = validate(passport);
    if (!result.isValid) return null;
    final c = result.formattedValue!;
    return '${c.substring(0, 2)} ${c.substring(2)}';
  }
}
