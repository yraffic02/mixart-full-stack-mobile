import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:mixart_app/core/utils/currency_formatter.dart';

class RealInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    String digits = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');

    if (digits.isEmpty) return const TextEditingValue();

    double value = double.parse(digits) / 100;

    final formatted = CurrencyFormatter.format(value.toString());

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}
