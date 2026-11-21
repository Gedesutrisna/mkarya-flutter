import 'package:intl/intl.dart';

class Formatters {
  Formatters._();

  static String currency(num amount) {
    try {
      return NumberFormat.currency(
        symbol: 'Rp ',
        decimalDigits: 0,
      ).format(amount);
    } catch (_) {
      return 'Rp $amount';
    }
  }

  static String date(DateTime dateTime) {
    try {
      return DateFormat('dd MMM yyyy').format(dateTime);
    } catch (_) {
      return '${dateTime.day}/${dateTime.month}/${dateTime.year}';
    }
  }
}
