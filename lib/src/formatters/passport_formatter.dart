import 'package:flutter/services.dart';

class PassportFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text =
        newValue.text.toUpperCase().replaceAll(RegExp(r'[^A-Z0-9]'), '');
    String formatted;

    if (text.length <= 2) {
      formatted = text;
    } else {
      final letters = text.substring(0, 2);
      final digits = text.substring(2);
      final limitedDigits = digits.length > 7 ? digits.substring(0, 7) : digits;
      formatted = '$letters $limitedDigits';
    }

    return newValue.copyWith(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}
