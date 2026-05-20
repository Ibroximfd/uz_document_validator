import '../models/validation_result.dart';

/// O'zbekiston avtomobil raqamlari validatori.
///
/// Standart format: 2 raqam (hudud kodi) + 3 raqam + 2 lotin harfi.
/// Misol: 01A123BC, 30B456CD.
/// Yangi format ham qabul qilinadi: XX 000 AAA (01 234 ABC).
class LicensePlateValidator {
  /// Eski format: 01A123BC (2 raqam + 1 harf + 3 raqam + 2 harf)
  static final RegExp _oldFormat = RegExp(r'^(\d{2})([A-Z])(\d{3})([A-Z]{2})$');

  /// Yangi format: 01234ABC (2 raqam + 3 raqam + 3 harf)
  static final RegExp _newFormat = RegExp(r'^(\d{2})(\d{3})([A-Z]{3})$');

  /// Hudud kodlari (01-99 oralig'ida).
  static bool _isValidRegion(int code) => code >= 1 && code <= 99;

  static ValidationResult validate(String plate) {
    if (plate.isEmpty) {
      return const ValidationResult.invalid(
        'Avtomobil raqami bo\'sh bo\'lishi mumkin emas',
      );
    }

    final cleaned = plate.replaceAll(RegExp(r'[\s\-]'), '').toUpperCase();

    final oldMatch = _oldFormat.firstMatch(cleaned);
    if (oldMatch != null) {
      final region = int.parse(oldMatch.group(1)!);
      if (!_isValidRegion(region)) {
        return const ValidationResult.invalid(
          'Hudud kodi noto\'g\'ri (01-99 oralig\'ida bo\'lishi kerak)',
        );
      }
      return ValidationResult.valid(formattedValue: cleaned);
    }

    final newMatch = _newFormat.firstMatch(cleaned);
    if (newMatch != null) {
      final region = int.parse(newMatch.group(1)!);
      if (!_isValidRegion(region)) {
        return const ValidationResult.invalid(
          'Hudud kodi noto\'g\'ri (01-99 oralig\'ida bo\'lishi kerak)',
        );
      }
      return ValidationResult.valid(formattedValue: cleaned);
    }

    return const ValidationResult.invalid(
      'Avtomobil raqami formati noto\'g\'ri. '
      'To\'g\'ri formatlar: 01A123BC yoki 01234ABC',
    );
  }

  static bool isValid(String plate) => validate(plate).isValid;
}
