import '../models/validation_result.dart';

class InnValidator {
  static ValidationResult validate(String inn) {
    if (inn.isEmpty) {
      return const ValidationResult.invalid(
        'INN/STIR bo\'sh bo\'lishi mumkin emas',
      );
    }

    final cleaned = inn.replaceAll(RegExp(r'\s'), '');

    if (!RegExp(r'^\d+$').hasMatch(cleaned)) {
      return const ValidationResult.invalid(
        'INN/STIR faqat raqamlardan iborat bo\'lishi kerak',
      );
    }

    if (cleaned.length != 9) {
      return const ValidationResult.invalid(
        'INN/STIR 9 ta raqamdan iborat bo\'lishi kerak',
      );
    }

    return ValidationResult.valid(formattedValue: cleaned);
  }

  static bool isValid(String inn) => validate(inn).isValid;
}
