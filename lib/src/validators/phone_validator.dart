import '../models/validation_result.dart';

class PhoneValidator {
  static const List<String> _validCodes = [
    '20', '33', '50', '55', '65', //
    '70', '71', '77', '78', '79',
    '88', '90', '91', '93', '94',
    '95', '97', '99',
  ];

  static const Map<String, String> _operators = {
    '20': 'Beeline (OQ)',
    '33': 'Humans',
    '50': 'Ucell',
    '55': 'Ucell',
    '65': 'UzMobile',
    '70': 'Beeline',
    '71': 'Beeline',
    '77': 'Uztelecom',
    '78': 'Uztelecom',
    '79': 'Uztelecom',
    '88': 'Mobiuz',
    '90': 'Beeline',
    '91': 'Ucell',
    '93': 'Humans',
    '94': 'Perfectum',
    '95': 'UMS',
    '97': 'UzMobile',
    '99': 'Humans',
  };

  /// +998XXXXXXXXX yoki 998XXXXXXXXX yoki 0XXXXXXXXX yoki XXXXXXXXX
  /// formatlarini qabul qiladi
  static ValidationResult validate(String phone) {
    if (phone.isEmpty) {
      return const ValidationResult.invalid(
        'Telefon raqami bo\'sh bo\'lishi mumkin emas',
      );
    }

    final cleaned = phone.replaceAll(RegExp(r'[\s\-\(\)]'), '');
    String digits;

    if (cleaned.startsWith('+998')) {
      digits = cleaned.substring(4);
    } else if (cleaned.startsWith('998')) {
      digits = cleaned.substring(3);
    } else if (cleaned.startsWith('0')) {
      digits = cleaned.substring(1);
    } else {
      digits = cleaned;
    }

    if (!RegExp(r'^\d+$').hasMatch(digits)) {
      return const ValidationResult.invalid(
        'Telefon raqamida noto\'g\'ri belgilar mavjud',
      );
    }

    if (digits.length != 9) {
      return ValidationResult.invalid(
        'Telefon raqami 9 ta raqamdan iborat bo\'lishi kerak '
        '(hozir: ${digits.length})',
      );
    }

    final code = digits.substring(0, 2);
    if (!_validCodes.contains(code)) {
      return ValidationResult.invalid(
        'Noto\'g\'ri operator kodi: $code. '
        'To\'g\'ri kodlar: ${_validCodes.join(", ")}',
      );
    }

    return ValidationResult.valid(formattedValue: '+998$digits');
  }

  static bool isValid(String phone) => validate(phone).isValid;

  /// Operatorni aniqlaydi
  static String? getOperator(String phone) {
    final result = validate(phone);
    if (!result.isValid) return null;
    final code = result.formattedValue!.substring(4, 6);
    return _operators[code];
  }
}
