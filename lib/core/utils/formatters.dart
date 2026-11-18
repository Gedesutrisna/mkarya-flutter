import 'package:intl/intl.dart';

class Formatters {
  Formatters._();

  /// Format angka ke format mata uang Rupiah, contoh: Rp 150.000
  static String currency(num amount) {
    try {
      final formatter = NumberFormat.currency(
        symbol: 'Rp ',
        decimalDigits: 0,
      );
      return formatter.format(amount);
    } catch (_) {
      return 'Rp ${amount.toStringAsFixed(0)}';
    }
  }

  /// Format DateTime ke tanggal, contoh: 17 Nov 2026
  static String date(DateTime dateTime) {
    try {
      final formatter = DateFormat('dd MMM yyyy');
      return formatter.format(dateTime);
    } catch (_) {
      return '${dateTime.day}/${dateTime.month}/${dateTime.year}';
    }
  }

  /// Format DateTime lengkap dengan jam, contoh: 17 Nov 2026, 14:30
  static String dateTime(DateTime dateTime) {
    try {
      final formatter = DateFormat('dd MMM yyyy, HH:mm');
      return formatter.format(dateTime);
    } catch (_) {
      return '${dateTime.day}/${dateTime.month}/${dateTime.year} ${dateTime.hour}:${dateTime.minute}';
    }
  }
}
