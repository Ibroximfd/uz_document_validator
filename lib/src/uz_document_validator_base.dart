import 'models/pinfl_info.dart';
import 'models/validation_result.dart';
import 'validators/inn_validator.dart';
import 'validators/license_plate_validator.dart';
import 'validators/passport_validator.dart';
import 'validators/phone_validator.dart';
import 'validators/pinfl_validator.dart';

export 'formatters/passport_formatter.dart';
export 'formatters/phone_formatter.dart';
export 'formatters/pinfl_formatter.dart';
export 'models/pinfl_info.dart';
export 'models/validation_result.dart';
export 'validators/inn_validator.dart';
export 'validators/license_plate_validator.dart';
export 'validators/passport_validator.dart';
export 'validators/phone_validator.dart';
export 'validators/pinfl_validator.dart';

/// O'zbekiston hujjatlari uchun asosiy validator sinf
class UzValidator {
  UzValidator._();

  // ─── PINFL ───────────────────────────────────────────────
  static ValidationResult pinfl(String value) => PinflValidator.validate(value);

  static bool isPinflValid(String value) => PinflValidator.isValid(value);

  static PinflInfo? parsePinfl(String value) => PinflValidator.parse(value);

  // ─── Pasport ─────────────────────────────────────────────
  static ValidationResult passport(String value) =>
      PassportValidator.validate(value);

  static bool isPassportValid(String value) => PassportValidator.isValid(value);

  static String? formatPassport(String value) =>
      PassportValidator.format(value);

  // ─── INN / STIR ──────────────────────────────────────────
  static ValidationResult inn(String value) => InnValidator.validate(value);

  static bool isInnValid(String value) => InnValidator.isValid(value);

  // ─── Telefon ─────────────────────────────────────────────
  static ValidationResult phone(String value) => PhoneValidator.validate(value);

  static bool isPhoneValid(String value) => PhoneValidator.isValid(value);

  static String? getPhoneOperator(String value) =>
      PhoneValidator.getOperator(value);

  // ─── Avtomobil raqami ────────────────────────────────────
  static ValidationResult licensePlate(String value) =>
      LicensePlateValidator.validate(value);

  static bool isLicensePlateValid(String value) =>
      LicensePlateValidator.isValid(value);
}
