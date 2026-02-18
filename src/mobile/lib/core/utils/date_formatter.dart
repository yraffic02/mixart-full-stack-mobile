import 'package:intl/intl.dart';

class DateFormatter {
  DateFormatter._();

  static String toBr(DateTime date) {
    return DateFormat('dd/MM/yyyy').format(date);
  }

  static String toBrWithTime(DateTime date) {
    return DateFormat('dd/MM/yyyy HH:mm').format(date);
  }

  static String currency(double value) {
    return NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$').format(value);
  }

  static DateTime? parseIso(String? value) {
    if (value == null) return null;
    return DateTime.tryParse(value);
  }
}
