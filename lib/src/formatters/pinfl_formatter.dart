import 'package:flutter/services.dart';

class PinflFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digits = newValue.text.replaceAll(RegExp(r'\D'), '');
    final limited = digits.length > 14 ? digits.substring(0, 14) : digits;
    return newValue.copyWith(
      text: limited,
      selection: TextSelection.collapsed(offset: limited.length),
    );
  }
}
