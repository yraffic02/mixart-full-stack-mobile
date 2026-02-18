import 'package:currency_text_input_formatter/currency_text_input_formatter.dart';
import 'package:intl/intl.dart';

class CurrencyFormatter {
  static String format(String value) {
    return NumberFormat.currency(
      locale: 'pt_BR',
      symbol: 'R\$',
    ).format(double.parse(value.replaceAll(',', '.')));
  }
}
